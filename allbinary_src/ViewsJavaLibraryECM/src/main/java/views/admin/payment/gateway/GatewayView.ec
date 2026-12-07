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
// package views.admin.payment.gateway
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
import "StringValidationUtil"
import "HttpServletRequest"
import "PaymentGatewayEntityFactory"
import "BasicPaymentTypeUtil"
import "PaymentGatewayInterface"
import "PaymentGatewayComponent"
import "LogConfigTypes"
import "LogConfigTypeFactory"

public class GatewayView : PaymentGatewayViewAbstract
{
public:
   LogUtil logUtil;

   void jfields_GatewayView()
   {
    this.logUtil = LogUtil_getInstance();
   }
   GatewayView jinit_GatewayView_1(JObject transformInfoInterface)
   {
      {
        jinit_PaymentGatewayViewAbstract_1(transformInfoInterface);
        jfields_GatewayView();
      }
      return this;
   }
   virtual void getFormData(HttpServletRequest request)
   {
      StringValidationUtil jtemp1;
      PaymentGatewayPrimaryKey jtemp2;
      PaymentGatewayPrimaryKey jtemp3;
      WeblisketSession jtemp4;
        PaymentGatewayViewAbstract::getFormData(request);
        jtemp2 = this.getPaymentGatewayPrimaryKey();
        jtemp1 = StringValidationUtil_getInstance();
        if (jtemp1.isEmpty(jtemp2.getName())) {
            jtemp4 = this.getWeblisketSession();
            jtemp3 = this.getPaymentGatewayPrimaryKey();
            jtemp3.setName(jtemp4.getPaymentMethod());
        }
   }
   virtual JString view()
   {
      PaymentGatewayEntity jtemp5;
      PaymentGatewayPrimaryKey jtemp6;
      BasicPaymentTypeUtil jtemp7;
      PaymentGatewayPrimaryKey jtemp8;
      PaymentGatewayComponent jtemp9;
      LogConfigTypeFactory jtemp10;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            JObject paymentGatewayInterface;
            jtemp8 = this.getPaymentGatewayPrimaryKey();
            jtemp6 = this.getPaymentGatewayPrimaryKey();
            jtemp7 = BasicPaymentTypeUtil_getInstance();
            jtemp5 = PaymentGatewayEntityFactory_getInstance();
            paymentGatewayInterface = jtemp5.getPaymentGatewayInterface(jtemp6.getStoreName(), jtemp7.get_(jtemp8.getName()));
            jtemp9 = (PaymentGatewayComponent { }).jinit_PaymentGatewayComponent_2(this.getTransformInfoInterface(), paymentGatewayInterface);
            { JString jreturnValue = jtemp9.view(); JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp10 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp10.VIEWERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("edit()"), e);
            }
            JR_throw(e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
};


void GatewayView_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


