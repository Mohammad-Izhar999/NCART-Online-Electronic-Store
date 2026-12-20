package com.Ncart.Bean;

import java.io.Serializable;

public class ProductBean implements Serializable {

    private String pCode, pName, pComp, pPrice, pQty, pImage;

    public String getpCode() {
        return pCode;
    }

    public void setpCode(String pCode) {
        this.pCode = pCode;
    }

    public String getpName() {
        return pName;
    }

    public void setpName(String pName) {
        this.pName = pName;
    }

    public String getpComp() {
        return pComp;
    }

    public void setpComp(String pComp) {
        this.pComp = pComp;
    }

    public String getpPrice() {
        return pPrice;
    }

    public void setpPrice(String pPrice) {
        this.pPrice = pPrice;
    }

    public String getpQty() {
        return pQty;
    }

    public void setpQty(String pQty) {
        this.pQty = pQty;
    }

    public String getpImage() {
        return pImage;
    }

    public void setpImage(String pImage) {
        this.pImage = pImage;
    }

    public ProductBean() {
    }
}
