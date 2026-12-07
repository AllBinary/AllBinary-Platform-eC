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
// package views.generic.shipping
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "HttpStoreComponentView"
import "DomNodeInterface"
import "LogUtil"
import "ShippingMethods"
import "StoreFrontInterface"
import "StoreFrontFactory"
import "TransformInfoInterface"
import "ShippingMethodsData"
import "Node"
import "OrderInterface"
import "BasketInterface"
import "ShippingAddressesEntityFactory"
import "StreetAddressesEntityInterface"
import "StreetAddress"
import "BasicArrayList"
import "ShippingInterface"
import "Money"
import "TaxFactory"
import "ModDomHelper"
import "EntryData"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "Document"

public class ShippingMethodsView : HttpStoreComponentView
{
public:
   LogUtil logUtil;
   ShippingMethods shippingMethods;
   JObject storeFrontInterface;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "DomNodeInterface") || HttpStoreComponentView::jimplements(jname);
   }

   void jfields_ShippingMethodsView()
   {
    this.logUtil = LogUtil_getInstance();
   }
   ShippingMethodsView jinit_ShippingMethodsView_1(JObject transformInfoInterface)
   {
      JObject jtemp1;
      {
        jinit_HttpStoreComponentView_1(transformInfoInterface);
        jfields_ShippingMethodsView();
        jtemp1 = this.getTransformInfoInterface();
        this.storeFrontInterface = StoreFrontFactory_getInstance1(((JString)((void * (*)(void *))JR_method(jtemp1, "getStoreName"))(jtemp1)));
        this.shippingMethods = (ShippingMethods { }).jinit_ShippingMethods_2(this.abeClientInformation, this.storeFrontInterface);
      }
      return this;
   }
   virtual Node toXmlNode(Document document)
   {
      WeblisketSession jtemp2;
      JObject jtemp3;
      WeblisketSession jtemp4;
      ShippingAddressesEntityFactory jtemp5;
      WeblisketSession jtemp6;
      TaxFactory jtemp7;
      TaxFactory jtemp8;
      EntryData jtemp9;
      JObject jtemp10;
      LogConfigTypeFactory jtemp11;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            Node shippingMethodsNode;
            JObject order;
            JObject basket;
            JObject shippingAddressesEntityInterface;
            StreetAddress streetAddress;
            BasicArrayList shippingVector;
            int size;
            shippingMethodsNode = document.createElement((ShippingMethodsData_jclinit(), ShippingMethodsData_SHIPPINGMETHODSORDERSUMMARIES));
            jtemp2 = this.getWeblisketSession();
            order = jtemp2.getOrder();
            jtemp4 = this.getWeblisketSession();
            jtemp3 = jtemp4.getOrder();
            basket = ((JObject)((void * (*)(void *))JR_method(jtemp3, "getBasket"))(jtemp3));
            jtemp6 = this.getWeblisketSession();
            jtemp5 = ShippingAddressesEntityFactory_getInstance();
            shippingAddressesEntityInterface = jtemp5.getInstance1(jtemp6.getUserName());
            streetAddress = ((StreetAddress)((void * (*)(void *))JR_method(shippingAddressesEntityInterface, "getDefault"))(shippingAddressesEntityInterface));
            shippingVector = this.shippingMethods.get_();
            size = shippingVector.size();
            { int index; for (index = 0; index < size; index++) {
                Node shippingMethodNode;
                JObject shipping;
                JObject shippingView;
                Money shippingCost;
                Money subTotal;
                Float taxRate;
                Money tax;
                Money total;
                shippingMethodNode = document.createElement((ShippingMethodsData_jclinit(), ShippingMethodsData_SHIPPINGMETHODORDERSUMMARY));
                shipping = ((JObject)(shippingVector.get_(index)));
                shippingView = ((JObject)(shipping));
                shippingMethodNode.appendChild(((Node)((void * (*)(void *, void *))JR_method(shippingView, "toXmlNode"))(shippingView, document)));
                shippingCost = ((Money)((void * (*)(void *, void *))JR_method(shipping, "getCost"))(shipping, order));
                subTotal = ((Money)((void * (*)(void *))JR_method(basket, "getSubTotal"))(basket));
                jtemp8 = TaxFactory_getInstance();
                jtemp7 = jtemp8.getInstance2(this.abeClientInformation, this.storeFrontInterface);
                taxRate = jtemp7.getTaxRate(streetAddress, this.storeFrontInterface);
                tax = (Money { }).jinit_Money_0();
                total = (Money { }).jinit_Money_0();
                total.add_1_String(shippingCost.toString());
                total.add_1_String(subTotal.toString());
                tax.add_1_String(total.toString());
                tax.multiply_1_Float(taxRate);
                total.add_1_String(tax.toString());
                shippingMethodNode.appendChild(ModDomHelper_createNameValueNodes_3_DocumentStringString(document, (ShippingMethodsData_jclinit(), ShippingMethodsData_SHIPPINGCOST), shippingCost.toString()));
                shippingMethodNode.appendChild(ModDomHelper_createNameValueNodes_3_DocumentStringString(document, (ShippingMethodsData_jclinit(), ShippingMethodsData_TAXRATE), taxRate.toString()));
                shippingMethodNode.appendChild(ModDomHelper_createNameValueNodes_3_DocumentStringString(document, (ShippingMethodsData_jclinit(), ShippingMethodsData_SUBTOTAL), subTotal.toString()));
                shippingMethodNode.appendChild(ModDomHelper_createNameValueNodes_3_DocumentStringString(document, (ShippingMethodsData_jclinit(), ShippingMethodsData_TAX), tax.toString()));
                shippingMethodNode.appendChild(ModDomHelper_createNameValueNodes_3_DocumentStringString(document, (ShippingMethodsData_jclinit(), ShippingMethodsData_TOTAL), total.toString()));
                jtemp9 = EntryData_getInstance();
                jtemp10 = this.shippingMethods.getDefault();
                shippingMethodNode.appendChild(ModDomHelper_createNameValueNodes_3_DocumentStringString(document, jtemp9.DEFAULT, ((JString)((void * (*)(void *))JR_method(jtemp10, "getName"))(jtemp10))));
                shippingMethodsNode.appendChild(shippingMethodNode);
            } }
            { Node jreturnValue = shippingMethodsNode; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp11 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp11.XSLLOGGINGERROR)) {
                this.logUtil.put(this.commonStrings.FAILURE, this, JR_lit("toXmlNode"), e);
            }
            JR_throw(e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual void addDomNodeInterfaces()
   {
        this.addDomNodeInterface(((JObject)(this)));
   }
   virtual JString view()
   {
      LogConfigTypeFactory jtemp12;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            this.addDomNodeInterfaces();
            { JString jreturnValue = HttpStoreComponentView::view(); JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            JString error;
            error = JR_lit("Failed to view ShippingMethods");
            jtemp12 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp12.TAGHELPERERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("view()"), e);
            }
            return error;
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
};


void ShippingMethodsView_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


