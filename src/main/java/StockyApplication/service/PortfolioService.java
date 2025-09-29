package StockyApplication.service;

import StockyApplication.entity.StockPrice;
import StockyApplication.repository.StockPriceRepository;
import org.springframework.stereotype.Service;

import java.math.BigDecimal;
import java.time.Instant;

@Service
public class PortfolioService {
    private final StockPriceRepository repo;

    public PortfolioService(StockPriceRepository repo) {
        this.repo = repo;
    }

    public BigDecimal getCurrentPrice(String stockSymbol) {
        return repo.findById(stockSymbol)
                .map(StockPrice::getPriceInr)
                .orElseGet(() -> {
                    BigDecimal randomPrice = BigDecimal.valueOf(1000 + Math.random()*2000);
                    StockPrice sp = new StockPrice();
                    sp.setStockSymbol(stockSymbol);
                    sp.setPriceInr(randomPrice);
                    sp.setUpdatedAt(Instant.now());
                    repo.save(sp);
                    return randomPrice;
                });
    }
}
