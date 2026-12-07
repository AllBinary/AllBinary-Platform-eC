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
// package views.generic.order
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
import "HttpServletRequest"
import "Order"
import "OrderHistory"
import "BasketReview"
import "TransformInfoInterface"
import "OrderData"
import "Basket"
import "Node"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "Document"

public class OrderView : HttpStoreComponentView
{
public:
   LogUtil logUtil;
   HttpServletRequest request;
   Order order;
   OrderHistory orderHistory;
   BasketReview basketReview;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "DomNodeInterface") || HttpStoreComponentView::jimplements(jname);
   }

   void jfields_OrderView()
   {
    this.logUtil = LogUtil_getInstance();
   }
   OrderView jinit_OrderView_1(JObject transformInfoInterface)
   {
      PageContext jtemp1;
      {
        jinit_HttpStoreComponentView_1(transformInfoInterface);
        jfields_OrderView();
        jtemp1 = this.getPageContext();
        this.request = ((HttpServletRequest)(jtemp1.getRequest()));
        this.getFormData();
      }
      return this;
   }
   void getFormData()
   {
      JObject jtemp2;
      WeblisketSession jtemp3;
        JString id;
        id = this.request.getParameter((OrderData_jclinit(), OrderData_ID));
        if (id == null) {
            jtemp3 = this.getWeblisketSession();
            jtemp2 = jtemp3.getOrder();
            id = ((JString)((void * (*)(void *))JR_method(jtemp2, "getId"))(jtemp2));
        }
        this.order = (Order { }).jinit_Order_1((Basket { }).jinit_Basket_0());
        this.order.setId(id);
   }
   virtual Node toXmlNode(Document document)
   {
      LogConfigTypeFactory jtemp4;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            Node orderHistoryNode;
            Node node;
            orderHistoryNode = this.orderHistory.toXmlNode(document);
            node = document.createElement(this.orderHistory.getPaymentMethod());
            orderHistoryNode.appendChild(this.basketReview.toXmlNode(document));
            node.appendChild(orderHistoryNode);
            { Node jreturnValue = node; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp4 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp4.XSLLOGGINGERROR)) {
                this.logUtil.put(this.commonStrings.FAILURE, this, JR_lit("toXmlNode"), e);
            }
            return null;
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
      LogConfigTypeFactory jtemp5;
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
            jtemp5 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp5.TAGHELPERERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("view()"), e);
            }
            JR_throw(e);
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
};


void OrderView_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


