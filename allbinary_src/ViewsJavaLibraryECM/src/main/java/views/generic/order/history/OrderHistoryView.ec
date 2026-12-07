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
// package views.generic.order.history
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
import "OrderHistoryData"
import "TransformInfoInterface"
import "OrderData"
import "Node"
import "OrderHistoryEntity"
import "BasicArrayList"
import "OrderHistory"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "ModDomHelper"
import "GLOBALS2"
import "Document"

public class OrderHistoryView : HttpStoreComponentView
{
public:
   LogUtil logUtil;
   HttpServletRequest request;
   JString shipped;
   JString partiallyShipped;
   JString processing;
   JString preprocessing;
   JString cancelled;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "DomNodeInterface") || HttpStoreComponentView::jimplements(jname);
   }

   void jfields_OrderHistoryView()
   {
    this.logUtil = LogUtil_getInstance();
   }
   OrderHistoryView jinit_OrderHistoryView_1(JObject transformInfoInterface)
   {
      PageContext jtemp1;
      {
        jinit_HttpStoreComponentView_1(transformInfoInterface);
        jfields_OrderHistoryView();
        jtemp1 = this.getPageContext();
        this.request = ((HttpServletRequest)(jtemp1.getRequest()));
        this.preprocessing = this.request.getParameter((OrderHistoryData_jclinit(), OrderHistoryData_PREPROCESSINGNAME));
        this.shipped = this.request.getParameter((OrderHistoryData_jclinit(), OrderHistoryData_SHIPPEDNAME));
        this.partiallyShipped = this.request.getParameter((OrderHistoryData_jclinit(), OrderHistoryData_PARTIALLYSHIPPEDNAME));
        this.processing = this.request.getParameter((OrderHistoryData_jclinit(), OrderHistoryData_PROCESSINGNAME));
        this.cancelled = this.request.getParameter((OrderHistoryData_jclinit(), OrderHistoryData_CANCELLEDNAME));
      }
      return this;
   }
   virtual Node toXmlNode(Document document)
   {
      WeblisketSession jtemp2;
      LogConfigTypeFactory jtemp3;
      LogConfigTypeFactory jtemp4;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            Node node;
            OrderHistoryEntity orderHistoryEntity;
            BasicArrayList orderReviewVector;
            int size;
            node = document.createElement((OrderData_jclinit(), OrderData_ORDERS));
            orderHistoryEntity = (OrderHistoryEntity { }).jinit_OrderHistoryEntity_0();
            jtemp2 = this.getWeblisketSession();
            orderReviewVector = orderHistoryEntity.getOrders_1(jtemp2.getUserName());
            size = orderReviewVector.size();
            { int index; for (index = 0; index < size; index++) {
                OrderHistory orderHistory;
                Node orderHistoryNode;
                Node orderNode;
                orderHistory = ((OrderHistory)(orderReviewVector.get_(index)));
                orderHistoryNode = orderHistory.toXmlNode(document);
                orderNode = document.createElement(orderHistory.getPaymentMethod());
                node.appendChild(orderHistory.toXmlNode(document));
            } }
            jtemp3 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp3.VIEW)) {
                this.logUtil.putF(JR_lit("Attempt to View a users order history"), this, JR_lit("view"));
            }
            node.appendChild(ModDomHelper_createNameValueNodes_3_DocumentStringString(document, (OrderHistoryData_jclinit(), OrderHistoryData_PREPROCESSINGNAME), (OrderHistoryData_jclinit(), OrderHistoryData_PREPROCESSING)));
            node.appendChild(ModDomHelper_createNameValueNodes_3_DocumentStringString(document, (OrderHistoryData_jclinit(), OrderHistoryData_PROCESSINGNAME), (OrderHistoryData_jclinit(), OrderHistoryData_PROCESSING)));
            node.appendChild(ModDomHelper_createNameValueNodes_3_DocumentStringString(document, (OrderHistoryData_jclinit(), OrderHistoryData_CANCELLEDNAME), (OrderHistoryData_jclinit(), OrderHistoryData_CANCELLED)));
            node.appendChild(ModDomHelper_createNameValueNodes_3_DocumentStringString(document, (OrderHistoryData_jclinit(), OrderHistoryData_PARTIALLYSHIPPEDNAME), (OrderHistoryData_jclinit(), OrderHistoryData_PARTIALLYSHIPPED)));
            node.appendChild(ModDomHelper_createNameValueNodes_3_DocumentStringString(document, (OrderHistoryData_jclinit(), OrderHistoryData_SHIPPEDNAME), (OrderHistoryData_jclinit(), OrderHistoryData_SHIPPED)));
            node.appendChild(ModDomHelper_createNameValueNodes_3_DocumentStringString(document, (GLOBALS2_jclinit(), GLOBALS2_VIEWNAME), (GLOBALS2_jclinit(), GLOBALS2_VIEW)));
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


void OrderHistoryView_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


