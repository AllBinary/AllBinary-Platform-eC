/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 *  
 */
// Generated Code Do Not Modify
// package org.allbinary.logic.visual.transform.info
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class BasicViewData : JObject
{
public:
   JString GENERICDIR;
   JString USERDIR;
   JString ADDRESSDIR;
   JString BILLINGADDRESSDIR;
   JString SHIPPINGADDRESSDIR;
   JString COMMERCEDIR;
   JString INVENTORYDIR;
   JString BASKETDIR;
   JString ITEMDIR;
   JString MONEYDIR;
   JString SHIPPINGDIR;
   JString ORDERDIR;
   JString ORDEREMAILDIR;
   JString ORDERHISTORYDIR;
   JString ORDERREVIEWDIR;
   JString PAYMENTDIR;
   JString GENERATIONDIR;
   JString PRODUCTSDIR;
   JString IGNOREXMLXSL;
   JString REVIEWORDERVIEWXSL;
   JString ORDERVIEWXSL;
   JString INVENTORYXSL;
   JString BASKETXSL;
   JString CHECKOUTBASKETXSL;
   JString MINIBASKETXSL;
   JString BILLINGADDRESSCHANGEFORMXSL;
   JString BILLINGADDRESSINPUTFORMXSL;
   JString BILLINGADDRESSVIEWXSL;
   JString SHIPPINGADDRESSCHANGEFORMXSL;
   JString SHIPPINGADDRESSINPUTFORMXSL;
   JString SHIPPINGADDRESSVIEWXSL;
   JString NEWTAXADDRESSXSL;
   JString EDITTAXADDRESSXSL;
   JString SHIPPINGMETHODSXSL;
   JString ORDERCUSTOMEREMAILVIEWXSL;
   JString ORDERMANAGEREMAILVIEWXSL;
   JString EDITCUSTOMERXSL;
   JString ORDERHISTORYXSL;
   JString PAYMENTVIEWXSL;
   JString SUMMARYXSL;
   JString PAYMENTGATEWAYOPTIONSXSL;
   JString MAKEPAYMENTVIEWXSL;

   void jfields_BasicViewData()
   {
    this.GENERICDIR = JR_lit("generic/");
    this.USERDIR = JR_concat(JR_ofString(this.GENERICDIR), JR_ofString(JR_lit("user/")));
    this.ADDRESSDIR = JR_concat(JR_ofString(this.USERDIR), JR_ofString(JR_lit("address/")));
    this.BILLINGADDRESSDIR = JR_concat(JR_ofString(this.ADDRESSDIR), JR_ofString(JR_lit("billing/")));
    this.SHIPPINGADDRESSDIR = JR_concat(JR_ofString(this.ADDRESSDIR), JR_ofString(JR_lit("shipping/")));
    this.COMMERCEDIR = JR_concat(JR_ofString(this.USERDIR), JR_ofString(JR_lit("commerce/")));
    this.INVENTORYDIR = JR_concat(JR_ofString(this.COMMERCEDIR), JR_ofString(JR_lit("inventory/")));
    this.BASKETDIR = JR_concat(JR_ofString(this.INVENTORYDIR), JR_ofString(JR_lit("basket/")));
    this.ITEMDIR = JR_concat(JR_ofString(this.INVENTORYDIR), JR_ofString(JR_lit("item/")));
    this.MONEYDIR = JR_concat(JR_ofString(this.COMMERCEDIR), JR_ofString(JR_lit("money/")));
    this.SHIPPINGDIR = JR_concat(JR_ofString(this.COMMERCEDIR), JR_ofString(JR_lit("shipping/")));
    this.ORDERDIR = JR_concat(JR_ofString(this.INVENTORYDIR), JR_ofString(JR_lit("order/")));
    this.ORDEREMAILDIR = JR_concat(JR_ofString(this.ORDERDIR), JR_ofString(JR_lit("email/")));
    this.ORDERHISTORYDIR = JR_concat(JR_ofString(this.ORDERDIR), JR_ofString(JR_lit("history/")));
    this.ORDERREVIEWDIR = JR_concat(JR_ofString(this.ORDERDIR), JR_ofString(JR_lit("review/")));
    this.PAYMENTDIR = JR_concat(JR_ofString(this.MONEYDIR), JR_ofString(JR_lit("payment/")));
    this.GENERATIONDIR = JR_concat(JR_ofString(this.GENERICDIR), JR_ofString(JR_lit("generation/")));
    this.PRODUCTSDIR = JR_concat(JR_ofString(this.GENERICDIR), JR_ofString(JR_lit("products/")));
    this.IGNOREXMLXSL = JR_concat(JR_ofString(this.GENERICDIR), JR_ofString(JR_lit("ignoreXmlView.xsl")));
    this.REVIEWORDERVIEWXSL = JR_concat(JR_ofString(this.ORDERREVIEWDIR), JR_ofString(JR_lit("reviewOrderView.xsl")));
    this.ORDERVIEWXSL = this.REVIEWORDERVIEWXSL;
    this.INVENTORYXSL = JR_concat(JR_ofString(this.INVENTORYDIR), JR_ofString(JR_lit("inventory.xsl")));
    this.BASKETXSL = JR_concat(JR_ofString(this.BASKETDIR), JR_ofString(JR_lit("basket.xsl")));
    this.CHECKOUTBASKETXSL = JR_concat(JR_ofString(this.BASKETDIR), JR_ofString(JR_lit("staticBasket.xsl")));
    this.MINIBASKETXSL = JR_concat(JR_ofString(this.BASKETDIR), JR_ofString(JR_lit("miniBasket.xsl")));
    this.BILLINGADDRESSCHANGEFORMXSL = JR_concat(JR_ofString(this.BILLINGADDRESSDIR), JR_ofString(JR_lit("billingAddressChangeForm.xsl")));
    this.BILLINGADDRESSINPUTFORMXSL = JR_concat(JR_ofString(this.BILLINGADDRESSDIR), JR_ofString(JR_lit("billingAddressInputForm.xsl")));
    this.BILLINGADDRESSVIEWXSL = JR_concat(JR_ofString(this.BILLINGADDRESSDIR), JR_ofString(JR_lit("billingAddressView.xsl")));
    this.SHIPPINGADDRESSCHANGEFORMXSL = JR_concat(JR_ofString(this.SHIPPINGADDRESSDIR), JR_ofString(JR_lit("shippingAddressChangeForm.xsl")));
    this.SHIPPINGADDRESSINPUTFORMXSL = JR_concat(JR_ofString(this.SHIPPINGADDRESSDIR), JR_ofString(JR_lit("shippingAddressInputForm.xsl")));
    this.SHIPPINGADDRESSVIEWXSL = JR_concat(JR_ofString(this.SHIPPINGADDRESSDIR), JR_ofString(JR_lit("shippingAddressView.xsl")));
    this.NEWTAXADDRESSXSL = JR_concat(JR_ofString(this.SHIPPINGADDRESSDIR), JR_ofString(JR_lit("newTaxAddressView.xsl")));
    this.EDITTAXADDRESSXSL = JR_concat(JR_ofString(this.SHIPPINGADDRESSDIR), JR_ofString(JR_lit("editTaxAddressView.xsl")));
    this.SHIPPINGMETHODSXSL = JR_concat(JR_ofString(this.SHIPPINGDIR), JR_ofString(JR_lit("shippingMethods.xsl")));
    this.ORDERCUSTOMEREMAILVIEWXSL = JR_concat(JR_ofString(this.ORDEREMAILDIR), JR_ofString(JR_lit("orderCustomerEmailView.xsl")));
    this.ORDERMANAGEREMAILVIEWXSL = JR_concat(JR_ofString(this.ORDEREMAILDIR), JR_ofString(JR_lit("orderManagerEmailView.xsl")));
    this.EDITCUSTOMERXSL = JR_concat(JR_ofString(this.USERDIR), JR_ofString(JR_lit("editCustomerInputForm.xsl")));
    this.ORDERHISTORYXSL = JR_concat(JR_ofString(this.ORDERHISTORYDIR), JR_ofString(JR_lit("orderHistory.xsl")));
    this.PAYMENTVIEWXSL = JR_concat(JR_ofString(this.PAYMENTDIR), JR_ofString(JR_lit("paymentView.xsl")));
    this.SUMMARYXSL = JR_concat(JR_ofString(this.ITEMDIR), JR_ofString(JR_lit("summary/summary.xsl")));
    this.PAYMENTGATEWAYOPTIONSXSL = JR_concat(JR_ofString(this.PAYMENTDIR), JR_ofString(JR_lit("paymentGatewayOptions.xsl")));
    this.MAKEPAYMENTVIEWXSL = JR_concat(JR_ofString(JR_concat(JR_ofString(this.PAYMENTDIR), JR_ofString(JR_lit("invoice/")))), JR_ofString(JR_lit("makePayment.xsl")));
   }
   BasicViewData jinit_BasicViewData_0()
   {
      jinit_JObject_0();
      jfields_BasicViewData();
      {
      }
      return this;
   }
};

BasicViewData BasicViewData_instance;

void BasicViewData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   BasicViewData_instance = (BasicViewData { }).jinit_BasicViewData_0();
}

BasicViewData BasicViewData_getInstance()
{
        return (BasicViewData_jclinit(), BasicViewData_instance);
}


