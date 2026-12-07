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
// package org.allbinary.business.user.commerce.inventory.order
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "Order"
import "OrderHistoryInterface"
import "StreetAddress"
import "Payment"
import "Money"
import "BasketInterface"
import "StoreFrontData"
import "OrderData"
import "ShippingMethodData"
import "EntryData"
import "PaymentData"
import "ShippingAddressData"
import "BillingAddressData"
import "UserData"
import "OrderHistoryData"
import "HashMap"
import "MoneyException"
import "StdUtil"
import "Date"
import "Set"
import "Node"
import "StringUtil"
import "ModDomHelper"
import "Document"

public class OrderHistory : Order
{
public:
   JString userName;
   StreetAddress shippingAddress;
   StreetAddress billingAddress;
   Payment payment;
   JString shipDate;
   JString orderDate;
   JString transDate;
   JString cancelDate;
   JString status;
   Money subTotal;
   Money shippingCost;
   Money taxes;
   Money total;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "OrderHistoryInterface") || Order::jimplements(jname);
   }
   OrderHistory jinit_OrderHistory_1(JObject basketInterface)
   {
      {
        jinit_Order_1(basketInterface);
      }
      return this;
   }
   OrderHistory jinit_OrderHistory_2_BasketInterfaceOrderHistory(JObject basketInterface, OrderHistory orderHistory)
   {
      {
        jinit_Order_6(orderHistory.getStoreName(), basketInterface, orderHistory.getId(), orderHistory.getShippingMethod(), orderHistory.getSpecial(), orderHistory.getPaymentMethod());
        this.userName = orderHistory.getUserName();
        this.shippingAddress = orderHistory.getShippingAddress();
        this.billingAddress = orderHistory.getBillingAddress();
        this.payment = orderHistory.getPaymentInfo();
        this.shipDate = orderHistory.getShipDate();
        this.orderDate = orderHistory.getOrderDate();
        this.transDate = orderHistory.getTransDate();
        this.cancelDate = orderHistory.getCancelDate();
        this.status = orderHistory.getStatus();
        this.subTotal = orderHistory.getSubTotal();
        this.shippingCost = orderHistory.getShippingCost();
        this.taxes = orderHistory.getTaxes();
        this.total = orderHistory.getTotal();
        Order::setUserComments(((JString)(orderHistory.getUserComments())));
        Order::setUserCancelComments(((JString)(orderHistory.getUserCancelComments())));
        Order::setStoreComments(((JString)(orderHistory.getStoreComments())));
        Order::setStoreCancelComments(((JString)(orderHistory.getStoreCancelComments())));
      }
      return this;
   }
   OrderHistory jinit_OrderHistory_2_BasketInterfaceHashMap(JObject basketInterface, HashMap orderHistoryHashMap)
   {
      StoreFrontData jtemp1;
      EntryData jtemp2;
      {
        jtemp1 = StoreFrontData_getInstance();
        jtemp2 = EntryData_getInstance();
        jinit_Order_6(((JString)(orderHistoryHashMap.get_(jtemp1.NAME))), basketInterface, ((JString)(orderHistoryHashMap.get_((OrderData_jclinit(), OrderData_ID)))), ((JString)(orderHistoryHashMap.get_((ShippingMethodData_jclinit(), ShippingMethodData_NAME)))), ((JString)(orderHistoryHashMap.get_(jtemp2.SPECIAL))), ((JString)(orderHistoryHashMap.get_((PaymentData_jclinit(), PaymentData_METHOD)))));
        this.shippingAddress = (StreetAddress { }).jinit_StreetAddress_6(((JString)(orderHistoryHashMap.get_((ShippingAddressData_jclinit(), ShippingAddressData_NAME)))), ((JString)(orderHistoryHashMap.get_((ShippingAddressData_jclinit(), ShippingAddressData_STREET)))), ((JString)(orderHistoryHashMap.get_((ShippingAddressData_jclinit(), ShippingAddressData_CITY)))), ((JString)(orderHistoryHashMap.get_((ShippingAddressData_jclinit(), ShippingAddressData_STATE)))), ((JString)(orderHistoryHashMap.get_((ShippingAddressData_jclinit(), ShippingAddressData_CODE)))), ((JString)(orderHistoryHashMap.get_((ShippingAddressData_jclinit(), ShippingAddressData_COUNTRY)))));
        this.billingAddress = (StreetAddress { }).jinit_StreetAddress_6(((JString)(orderHistoryHashMap.get_((BillingAddressData_jclinit(), BillingAddressData_NAME)))), ((JString)(orderHistoryHashMap.get_((BillingAddressData_jclinit(), BillingAddressData_STREET)))), ((JString)(orderHistoryHashMap.get_((BillingAddressData_jclinit(), BillingAddressData_CITY)))), ((JString)(orderHistoryHashMap.get_((BillingAddressData_jclinit(), BillingAddressData_STATE)))), ((JString)(orderHistoryHashMap.get_((BillingAddressData_jclinit(), BillingAddressData_CODE)))), ((JString)(orderHistoryHashMap.get_((BillingAddressData_jclinit(), BillingAddressData_COUNTRY)))));
        this.payment = (Payment { }).jinit_Payment_1_HashMap(orderHistoryHashMap);
        this.userName = ((JString)(orderHistoryHashMap.get_((UserData_jclinit(), UserData_USERNAME))));
        this.orderDate = ((JString)(orderHistoryHashMap.get_((OrderHistoryData_jclinit(), OrderHistoryData_ORDERDATE))));
        this.shipDate = ((JString)(orderHistoryHashMap.get_((OrderHistoryData_jclinit(), OrderHistoryData_SHIPPEDDATE))));
        this.transDate = ((JString)(orderHistoryHashMap.get_((OrderHistoryData_jclinit(), OrderHistoryData_TRANSDATE))));
        this.cancelDate = ((JString)(orderHistoryHashMap.get_((OrderHistoryData_jclinit(), OrderHistoryData_CANCELDATE))));
        this.status = ((JString)(orderHistoryHashMap.get_((OrderHistoryData_jclinit(), OrderHistoryData_STATUS))));
        this.subTotal = (Money { }).jinit_Money_1_String(((JString)(orderHistoryHashMap.get_((OrderHistoryData_jclinit(), OrderHistoryData_SUBTOTAL)))));
        this.total = (Money { }).jinit_Money_1_String(((JString)(orderHistoryHashMap.get_((OrderHistoryData_jclinit(), OrderHistoryData_TOTAL)))));
        this.shippingCost = (Money { }).jinit_Money_1_String(((JString)(orderHistoryHashMap.get_((OrderHistoryData_jclinit(), OrderHistoryData_SHIPPINGCOST)))));
        this.taxes = (Money { }).jinit_Money_1_String(((JString)(orderHistoryHashMap.get_((OrderHistoryData_jclinit(), OrderHistoryData_TAX)))));
        Order::setUserComments(((JString)(orderHistoryHashMap.get_((OrderData_jclinit(), OrderData_CUSTOMERCOMMENT)))));
        Order::setUserCancelComments(((JString)(orderHistoryHashMap.get_((OrderData_jclinit(), OrderData_CUSTOMERCANCELCOMMENT)))));
        Order::setStoreComments(((JString)(orderHistoryHashMap.get_((OrderData_jclinit(), OrderData_STORECOMMENT)))));
        Order::setStoreCancelComments(((JString)(orderHistoryHashMap.get_((OrderData_jclinit(), OrderData_STORECANCELCOMMENT)))));
      }
      return this;
   }
   virtual void setUserName(JString value)
   {
        this.userName = value;
   }
   virtual void setDefaultShippingAddress(StreetAddress shippingAddress)
   {
        this.shippingAddress = shippingAddress;
   }
   virtual void setBillingAddress(StreetAddress billingAddress)
   {
        this.billingAddress = billingAddress;
   }
   virtual void setPaymentInfo(Payment payment)
   {
        this.payment = payment;
   }
   virtual void setShipDate(JString value)
   {
        this.shipDate = value;
   }
   virtual void setOrderDate(JString value)
   {
        this.orderDate = value;
   }
   virtual void setTransDate(JString value)
   {
        this.transDate = value;
   }
   virtual void setCancelDate(JString value)
   {
        this.cancelDate = value;
   }
   virtual void setStatus(JString value)
   {
        this.status = value;
   }
   virtual void setSubTotal(Money value)
   {
        this.subTotal = value;
   }
   virtual void setShippingCost(Money value)
   {
        this.shippingCost = value;
   }
   virtual void setTaxes(Money value)
   {
        this.taxes = value;
   }
   virtual void setTotal(Money value)
   {
        this.total = value;
   }
   virtual JString getUserName()
   {
        return this.userName;
   }
   virtual StreetAddress getShippingAddress()
   {
        return this.shippingAddress;
   }
   virtual StreetAddress getBillingAddress()
   {
        return this.billingAddress;
   }
   virtual Payment getPaymentInfo()
   {
        return this.payment;
   }
   virtual JString getShipDate()
   {
        return this.shipDate;
   }
   virtual JString getOrderDate()
   {
        return this.orderDate;
   }
   virtual JString getTransDate()
   {
        return this.transDate;
   }
   virtual JString getCancelDate()
   {
        return this.cancelDate;
   }
   virtual JString getStatus()
   {
        return this.status;
   }
   virtual Money getSubTotal()
   {
        return this.subTotal;
   }
   virtual Money getShippingCost()
   {
        return this.shippingCost;
   }
   virtual Money getTaxes()
   {
        return this.taxes;
   }
   virtual Money getTotal()
   {
        return this.total;
   }
   virtual HashMap toHashMap()
   {
      StdUtil jtemp3;
      Date jtemp4;
      Long jtemp5;
      Date jtemp6;
      Long jtemp7;
      Date jtemp8;
      Long jtemp9;
      Date jtemp10;
      Long jtemp11;
        HashMap hashMap;
        jtemp3 = StdUtil_getInstance();
        hashMap = jtemp3.createHashMap();
        hashMap.put((UserData_jclinit(), UserData_USERNAME), this.userName);
        hashMap.put((OrderHistoryData_jclinit(), OrderHistoryData_ORDERDATE), this.orderDate);
        hashMap.put((OrderHistoryData_jclinit(), OrderHistoryData_SHIPPEDDATE), this.shipDate);
        hashMap.put((OrderHistoryData_jclinit(), OrderHistoryData_TRANSDATE), this.transDate);
        hashMap.put((OrderHistoryData_jclinit(), OrderHistoryData_CANCELDATE), this.cancelDate);
        jtemp5 = (Long { }).jinit_Long_1_String(this.orderDate);
        jtemp4 = (Date { }).jinit_Date_1(jtemp5.longValue());
        hashMap.put((OrderHistoryData_jclinit(), OrderHistoryData_ORDERDATEFORMATTED), jtemp4.toString());
        jtemp7 = (Long { }).jinit_Long_1_String(this.shipDate);
        jtemp6 = (Date { }).jinit_Date_1(jtemp7.longValue());
        hashMap.put((OrderHistoryData_jclinit(), OrderHistoryData_SHIPPEDDATEFORMATTED), jtemp6.toString());
        jtemp9 = (Long { }).jinit_Long_1_String(this.transDate);
        jtemp8 = (Date { }).jinit_Date_1(jtemp9.longValue());
        hashMap.put((OrderHistoryData_jclinit(), OrderHistoryData_TRANSDATEFORMATTED), jtemp8.toString());
        jtemp11 = (Long { }).jinit_Long_1_String(this.cancelDate);
        jtemp10 = (Date { }).jinit_Date_1(jtemp11.longValue());
        hashMap.put((OrderHistoryData_jclinit(), OrderHistoryData_CANCELDATEFORMATTED), jtemp10.toString());
        hashMap.put((OrderHistoryData_jclinit(), OrderHistoryData_STATUS), this.status);
        hashMap.put((OrderHistoryData_jclinit(), OrderHistoryData_SUBTOTAL), this.subTotal.toString());
        hashMap.put((OrderHistoryData_jclinit(), OrderHistoryData_TOTAL), this.total.toString());
        hashMap.put((OrderHistoryData_jclinit(), OrderHistoryData_SHIPPINGCOST), this.shippingCost.toString());
        hashMap.put((OrderHistoryData_jclinit(), OrderHistoryData_TAX), this.taxes.toString());
        return hashMap;
   }
   virtual Node toXmlNode(Document document)
   {
      StringUtil jtemp12;
        HashMap hashMap;
        JObject keySet;
        JObject * keyArray;
        int size;
        Node node;
        Node billingAddressNode;
        Node shippingAddressNode;
        hashMap = this.toHashMap();
        keySet = hashMap.keySet();
        keyArray = ((JObject *)((void * (*)(void *))JR_method(keySet, "toArray"))(keySet));
        size = JR_len(keyArray);
        node = document.createElement((OrderHistoryData_jclinit(), OrderHistoryData_ORDERHISTORY));
        node.appendChild(Order::toXmlNode(document));
        billingAddressNode = document.createElement((BillingAddressData_jclinit(), BillingAddressData_BILLINGADDRESS));
        billingAddressNode.appendChild(this.billingAddress.toXmlNode(document));
        shippingAddressNode = document.createElement((ShippingAddressData_jclinit(), ShippingAddressData_SHIPPINGADDRESS));
        shippingAddressNode.appendChild(this.shippingAddress.toXmlNode(document));
        node.appendChild(billingAddressNode);
        node.appendChild(shippingAddressNode);
        node.appendChild(this.payment.toXmlNode(document));
        { int i; for (i = 0; i < size; i++) {
            JString name;
            JString value;
            name = ((JString)(keyArray[i]));
            value = ((JString)(hashMap.get_(name)));
            jtemp12 = StringUtil_getInstance();
            value = jtemp12.getNonNull(value);
            node.appendChild(ModDomHelper_createNameValueNodes_3_DocumentStringString(document, name, value));
        } }
        return node;
   }
   virtual JString getPaymentMethod()
   {
        return Order::getPaymentMethod();
   }
};


void OrderHistory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


