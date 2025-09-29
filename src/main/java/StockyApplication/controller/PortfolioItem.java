package StockyApplication.controller;

import java.math.BigDecimal;

public class PortfolioItem {
    private String stockSymbol;
    private BigDecimal totalQuantity;
    private BigDecimal currentPrice;
    private BigDecimal currentValueINR;

    public String getStockSymbol() { return stockSymbol; }
    public void setStockSymbol(String stockSymbol) { this.stockSymbol = stockSymbol; }
    public BigDecimal getTotalQuantity() { return totalQuantity; }
    public void setTotalQuantity(BigDecimal totalQuantity) { this.totalQuantity = totalQuantity; }
    public BigDecimal getCurrentPrice() { return currentPrice; }
    public void setCurrentPrice(BigDecimal currentPrice) { this.currentPrice = currentPrice; }
    public BigDecimal getCurrentValueINR() { return currentValueINR; }
    public void setCurrentValueINR(BigDecimal currentValueINR) { this.currentValueINR = currentValueINR; }
}
