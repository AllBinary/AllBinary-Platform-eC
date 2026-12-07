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
// package views.generic.basket.mini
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
import "TransformInfoInterface"
import "BasketInterface"
import "BasketData"
import "Node"
import "SearchData"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "Document"

public class MiniBasketView : HttpStoreComponentView
{
public:
   LogUtil logUtil;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "DomNodeInterface") || HttpStoreComponentView::jimplements(jname);
   }

   void jfields_MiniBasketView()
   {
    this.logUtil = LogUtil_getInstance();
   }
   MiniBasketView jinit_MiniBasketView_1(JObject transformInfoInterface)
   {
      {
        jinit_HttpStoreComponentView_1(transformInfoInterface);
        jfields_MiniBasketView();
      }
      return this;
   }
   virtual Node toXmlNode(Document document)
   {
      JObject jtemp1;
      WeblisketSession jtemp2;
      Integer jtemp3;
      JString jtemp4;
      Money jtemp5;
      LogConfigTypeFactory jtemp6;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            JObject basketInterface;
            Node basketNode;
            Node totalNumberNode;
            Node totalNumberTextNode;
            Node totalWeightNode;
            Node totalWeightTextNode;
            Node subTotalNode;
            Node subTotalTextNode;
            jtemp2 = this.getWeblisketSession();
            jtemp1 = jtemp2.getOrder();
            basketInterface = ((JObject)((void * (*)(void *))JR_method(jtemp1, "getBasket"))(jtemp1));
            basketNode = document.createElement((BasketData_jclinit(), BasketData_BASKET));
            totalNumberNode = document.createElement((SearchData_jclinit(), SearchData_TOTAL_NUMBER_ITEMS));
            jtemp3 = ((Integer)((void * (*)(void *))JR_method(basketInterface, "getNumberOfItems"))(basketInterface));
            totalNumberTextNode = document.createTextNode(jtemp3.toString());
            totalNumberNode.appendChild(totalNumberTextNode);
            totalWeightNode = document.createElement((BasketData_jclinit(), BasketData_TOTALWEIGHT));
            jtemp4 = ((JString)((void * (*)(void *))JR_method(basketInterface, "getTotalWeight"))(basketInterface));
            totalWeightTextNode = document.createTextNode(jtemp4.toString());
            totalWeightNode.appendChild(totalWeightTextNode);
            subTotalNode = document.createElement((BasketData_jclinit(), BasketData_SUBTOTAL));
            jtemp5 = ((Money)((void * (*)(void *))JR_method(basketInterface, "getSubTotal"))(basketInterface));
            subTotalTextNode = document.createTextNode(jtemp5.toString());
            subTotalNode.appendChild(subTotalTextNode);
            basketNode.appendChild(totalNumberNode);
            basketNode.appendChild(totalWeightNode);
            basketNode.appendChild(subTotalNode);
            { Node jreturnValue = basketNode; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp6 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp6.XSLLOGGINGERROR)) {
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
      LogConfigTypeFactory jtemp7;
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
            jtemp7 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp7.TAGHELPERERROR)) {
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


void MiniBasketView_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


