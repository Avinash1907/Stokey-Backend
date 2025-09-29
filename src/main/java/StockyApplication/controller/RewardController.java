package StockyApplication.controller;

import StockyApplication.dto.RewardRequest;
import StockyApplication.entity.Reward;
import StockyApplication.service.RewardService;
import org.springframework.web.bind.annotation.*;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.List;
import java.util.Map;
import java.util.UUID;

@RestController
@RequestMapping("/")
public class RewardController {

    private final RewardService rewardService;

    public RewardController(RewardService rewardService) {
        this.rewardService = rewardService;
    }

    @PostMapping("reward")
    public Map<String,Object> rewardUser(@RequestBody RewardRequest req) {
        Reward r = rewardService.createReward((UUID) req.getUserId(), req.getStockSymbol(), req.getQuantity(), req.getTimestamp());
        return Map.of("status","success","rewardId",r.getUserId());
    }

    @GetMapping("/today-stocks/{userId}")
    public List<Reward> today(@PathVariable UUID userId) {
        return rewardService.getTodayRewards(userId);
    }

    @GetMapping("/historical-inr/{userId}")
    public Map<LocalDate, BigDecimal> historical(@PathVariable UUID userId) {
        return rewardService.getHistoricalInr(userId);
    }

    @GetMapping("/stats/{userId}")
    public Map<String,Object> stats(@PathVariable UUID userId) {
        return rewardService.getStats(userId);
    }

    @GetMapping("/portfolio/{userId}")
    public List<Map<String,Object>> portfolio(@PathVariable UUID userId) {
        return rewardService.getPortfolio(userId);
    }
}
