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
import "TransformInfoHttpComposite"
import "PaymentGatewayPrimaryKey"
import "HttpServletRequest"
import "TransformInfoInterface"
import "PaymentGatewayData"

public class PaymentGatewayViewAbstract : TransformInfoHttpComposite
{
public:
   PaymentGatewayPrimaryKey paymentGatewayPrimaryKey;
   PaymentGatewayViewAbstract jinit_PaymentGatewayViewAbstract_1(JObject transformInfoInterface)
   {
      {
        jinit_TransformInfoHttpComposite_1(transformInfoInterface);
        
        this.getFormData(((HttpServletRequest)(this.getPageContext().getRequest())));
      }
      return this;
   }
   virtual void getFormData(HttpServletRequest request)
   {
        JString storeName;
        JString gatewayName;
        
        storeName = this.getWeblisketSession().getStoreName();
        gatewayName = request.getParameter((PaymentGatewayData_jclinit(), PaymentGatewayData_NAME).toString());
        this.setPaymentGatewayPrimaryKey((PaymentGatewayPrimaryKey { }).jinit_PaymentGatewayPrimaryKey_2(storeName, gatewayName));
   }
   virtual PaymentGatewayPrimaryKey getPaymentGatewayPrimaryKey()
   {
        return this.paymentGatewayPrimaryKey;
   }
   virtual void setPaymentGatewayPrimaryKey(PaymentGatewayPrimaryKey paymentGatewayPrimaryKey)
   {
        this.paymentGatewayPrimaryKey = paymentGatewayPrimaryKey;
   }
};


void PaymentGatewayViewAbstract_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


