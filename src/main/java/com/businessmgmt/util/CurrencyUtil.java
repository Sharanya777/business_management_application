package com.businessmgmt.util;

import java.math.BigDecimal;
import java.text.DecimalFormat;

/**
 * Currency Utility Class
 * Provides currency formatting utilities
 */
public class CurrencyUtil {
    
    private static final DecimalFormat CURRENCY_FORMAT = new DecimalFormat("$#,##0.00");
    
    /**
     * Format BigDecimal as currency
     */
    public static String formatCurrency(BigDecimal amount) {
        if (amount == null) {
            return "$0.00";
        }
        return CURRENCY_FORMAT.format(amount);
    }
    
    /**
     * Format double as currency
     */
    public static String formatCurrency(double amount) {
        return CURRENCY_FORMAT.format(amount);
    }
}
