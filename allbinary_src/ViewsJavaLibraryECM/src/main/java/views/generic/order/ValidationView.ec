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
import "OrderView"
import "ValidationComponentInterface"
import "LogUtil"
import "TransformInfoInterface"
import "OrderHistoryFactory"
import "OrderItemsEntity"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "StringMaker"
import "Document"
import "Node"

public class ValidationView : OrderView
{
public:
   LogUtil logUtil;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "ValidationComponentInterface") || !strcmp(jname, "TransformInterface") || !strcmp(jname, "ValidationInterface") || !strcmp(jname, "DomDocumentMappingInterface") || !strcmp(jname, "CompositeTransformInfoInterface") || OrderView::jimplements(jname);
   }

   void jfields_ValidationView()
   {
    this.logUtil = LogUtil_getInstance();
   }
   ValidationView jinit_ValidationView_1(JObject transformInfoInterface)
   {
      {
        jinit_OrderView_1(transformInfoInterface);
        jfields_ValidationView();
      }
      return this;
   }
   virtual Boolean isValid()
   {
      LogConfigTypeFactory jtemp1;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            Boolean valid;
            valid = true;
            if (this.order.isIdValid() == false) {
                { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
            } else {
                OrderItemsEntity orderItems;
                this.orderHistory = OrderHistoryFactory_getInstance1(this.order.getId());
                if (this.orderHistory == null || this.orderHistory.isValid() == false) {
                    { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
                }
                orderItems = (OrderItemsEntity { }).jinit_OrderItemsEntity_0();
                this.basketReview = orderItems.getBasketReview(this.order.getId());
                if (this.basketReview == null || this.basketReview.isValid() == false) {
                    { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
                }
            }
            { Boolean jreturnValue = valid; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp1 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.VIEWERROR)) {
                this.logUtil.put(JR_lit("Failed to validate form"), this, this.commonStrings.IS_VALID, e);
            }
            return false;
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual JString validationInfo()
   {
      LogConfigTypeFactory jtemp2;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            StringMaker stringBuffer;
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            if (this.order.isIdValid() == false) {
                stringBuffer.append(this.order.getIdValidationInfo());
            } else {
                OrderItemsEntity orderItems;
                this.orderHistory = OrderHistoryFactory_getInstance1(this.order.getId());
                if (this.orderHistory == null || this.orderHistory.isValid() == false) {
                    stringBuffer.append(JR_lit("Order History data error for: "));
                    stringBuffer.append(this.order.getId());
                    stringBuffer.append(JR_lit("<br />"));
                }
                orderItems = (OrderItemsEntity { }).jinit_OrderItemsEntity_0();
                this.basketReview = orderItems.getBasketReview(this.order.getId());
                if (this.basketReview == null) {
                    stringBuffer.append(JR_lit("Order Items data error - does not exist for: "));
                    stringBuffer.append(this.order.getId());
                    stringBuffer.append(JR_lit("<br />"));
                } else if (this.basketReview.isValid() == false) {
                    stringBuffer.append(JR_lit("Order Items data error - not valid for: "));
                    stringBuffer.append(this.order.getId());
                    stringBuffer.append(JR_lit("<br />"));
                }
            }
            { JString jreturnValue = stringBuffer.toString(); JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            jtemp2 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.VIEWERROR)) {
                this.logUtil.put(JR_lit("Failed to generate validation error info"), this, JR_lit("validationInfo()"), e);
            }
            return JR_lit("Error Validating Form");
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   virtual Document toValidationInfoDoc()
   {
        return null;
   }
   virtual Node toValidationInfoNode(Document document)
   {
        return null;
   }
   virtual JObject getTransformInfoInterface()
   {
        return OrderView::getTransformInfoInterface();
   }
};


void ValidationView_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


