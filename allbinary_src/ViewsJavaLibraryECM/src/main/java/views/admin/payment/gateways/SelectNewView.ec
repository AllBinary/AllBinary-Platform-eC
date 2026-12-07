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
// package views.admin.payment.gateways
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "PaymentGatewayViewAbstract"
import "LogUtil"
import "TransformInfoInterface"
import "PaymentGatewayEntityFactory"
import "PaymentGatewayEntityInterface"
import "BasicArrayList"
import "BasicPaymentTypeUtil"
import "PaymentGatewaysView"
import "LogConfigTypes"
import "LogConfigTypeFactory"

public class SelectNewView : PaymentGatewayViewAbstract
{
public:
   LogUtil logUtil;

   void jfields_SelectNewView()
   {
    this.logUtil = LogUtil_getInstance();
   }
   SelectNewView jinit_SelectNewView_1(JObject transformInfoInterface)
   {
      {
        jinit_PaymentGatewayViewAbstract_1(transformInfoInterface);
        jfields_SelectNewView();
      }
      return this;
   }
   virtual JString view()
   {
      PaymentGatewayPrimaryKey jtemp1;
      BasicPaymentTypeUtil jtemp2;
      PaymentGatewaysView jtemp3;
      LogConfigTypeFactory jtemp4;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            JObject paymentGatewayEntityInterface;
            BasicArrayList existingGateways;
            BasicArrayList allGatewaysLessExisting;
            paymentGatewayEntityInterface = PaymentGatewayEntityFactory_getInstance();
            jtemp1 = this.getPaymentGatewayPrimaryKey();
            existingGateways = ((BasicArrayList)((void * (*)(void *, void *))JR_method(paymentGatewayEntityInterface, "findPaymentTypeVectorByStore"))(paymentGatewayEntityInterface, jtemp1.getStoreName()));
            jtemp2 = BasicPaymentTypeUtil_getInstance();
            allGatewaysLessExisting = jtemp2.difference(existingGateways);
            jtemp3 = (PaymentGatewaysView { }).jinit_PaymentGatewaysView_2(this.getTransformInfoInterface(), allGatewaysLessExisting);
            { JString jreturnValue = jtemp3.view(); JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp4 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp4.VIEWERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("view"), e);
            }
            JR_throw(e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
};


void SelectNewView_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


