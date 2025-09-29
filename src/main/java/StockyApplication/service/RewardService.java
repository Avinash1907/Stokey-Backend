package StockyApplication.service;

import StockyApplication.entity.Reward;
import StockyApplication.repository.RewardRepository;
import org.springframework.stereotype.Service;

import java.math.BigDecimal;
import java.time.Instant;
import java.time.LocalDate;
import java.time.ZoneOffset;
import java.util.*;
import java.util.stream.Collectors;

@Service
public class RewardService {
    private final RewardRepository rewardRepo;
    private final PriceService priceService;

    public RewardService(RewardRepository rewardRepo, PriceService priceService) {
        this.rewardRepo = rewardRepo;
        this.priceService = priceService;
    }

    public Reward createReward(UUID userId, String stock, BigDecimal qty, Instant ts) {
        Reward r = new Reward();
        r.setUserId(userId);
        r.setStockSymbol(stock);
        r.setQuantity(qty);
        r.setTimestamp(ts);
        return rewardRepo.save(r);
    }

    public List<Reward> getTodayRewards(UUID userId) {
        Instant start = LocalDate.now().atStartOfDay(ZoneOffset.UTC).toInstant();
        Instant end = LocalDate.now().plusDays(1).atStartOfDay(ZoneOffset.UTC).toInstant();
        return rewardRepo.findByUserIdAndTimestampBetween(userId, start, end);
    }

    public Map<LocalDate, BigDecimal> getHistoricalInr(UUID userId) {
        Map<LocalDate, BigDecimal> result = new TreeMap<>();
        rewardRepo.findAll().stream()
                .filter(r -> r.getUserId().equals(userId))
                .forEach(r -> {
                    LocalDate d = r.getTimestamp().atZone(ZoneOffset.UTC).toLocalDate();
                    if (d.isBefore(LocalDate.now())) {
                        BigDecimal val = priceService.getCurrentPrice(r.getStockSymbol()).multiply(r.getQuantity());
                        result.merge(d, val, BigDecimal::add);
                    }
                });
        return result;
    }

    public Map<String, Object> getStats(UUID userId) {
        // group today's rewards
        Map<String, BigDecimal> todayGroup = getTodayRewards(userId).stream()
                .collect(Collectors.groupingBy(Reward::getStockSymbol,
                        Collectors.reducing(BigDecimal.ZERO, Reward::getQuantity, BigDecimal::add)));

        // portfolio INR value
        Map<String, BigDecimal> totals = rewardRepo.findAll().stream()
                .filter(r -> r.getUserId().equals(userId))
                .collect(Collectors.groupingBy(Reward::getStockSymbol,
                        Collectors.reducing(BigDecimal.ZERO, Reward::getQuantity, BigDecimal::add)));

        BigDecimal portfolioValue = totals.entrySet().stream()
                .map(e -> priceService.getCurrentPrice(e.getKey()).multiply(e.getValue()))
                .reduce(BigDecimal.ZERO, BigDecimal::add);

        Map<String,Object> res = new HashMap<>();
        res.put("todayRewards", todayGroup);
        res.put("currentPortfolioValueINR", portfolioValue);
        return res;
    }

    public RewardRepository getRewardRepo() {
        return rewardRepo;
    }

    public PriceService getPriceService() {
        return priceService;
    }

    public List<Map<String,Object>> getPortfolio(UUID userId) {
        Map<String, BigDecimal> totals = rewardRepo.findAll().stream()
                .filter(r -> r.getUserId().equals(userId))
                .collect(Collectors.groupingBy(Reward::getStockSymbol,
                        Collectors.reducing(BigDecimal.ZERO, Reward::getQuantity, BigDecimal::add)));

        List<Map<String,Object>> portfolio = new ArrayList<>();
        totals.forEach((stock, qty) -> {
            BigDecimal price = priceService.getCurrentPrice(stock);
            Map<String,Object> item = new HashMap<>();
            item.put("stockSymbol", stock);
            item.put("totalQuantity", qty);
            item.put("currentPrice", price);
            item.put("currentValueINR", price.multiply(qty));
            portfolio.add(item);
        });
        return portfolio;
    }
}
