package StockyApplication.dto;

import java.math.BigDecimal;
import java.time.Instant;
import java.util.UUID;

public class RewardRequest {
    private UUID userId;
    private String stockSymbol;
    private BigDecimal quantity;

    public void setUserId(UUID userId) {
        this.userId = userId;
    }

    public String getStockSymbol() {
        return stockSymbol;
    }

    public void setStockSymbol(String stockSymbol) {
        this.stockSymbol = stockSymbol;
    }

    public BigDecimal getQuantity() {
        return quantity;
    }

    public void setQuantity(BigDecimal quantity) {
        this.quantity = quantity;
    }

    public Instant getTimestamp() {
        return timestamp;
    }

    public void setTimestamp(Instant timestamp) {
        this.timestamp = timestamp;
    }

    private Instant timestamp;

    public UUID getUserId() {
        return userId;
    }
}

