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
// package org.allbinary.business.user.commerce.money.payment.gateway
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "Serializable"
import "StringMaker"
import "StoreFront"
import "CommonSeps"
import "PaymentGateway"

public class PaymentGatewayPrimaryKey : JObject
{
public:
   JString storeName;
   JString name;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "Serializable") || JObject::jimplements(jname);
   }
   PaymentGatewayPrimaryKey jinit_PaymentGatewayPrimaryKey_2(JString storeName, JString gatewayName)
   {
      jinit_JObject_0();
      {
        this.setStoreName(storeName);
        this.setName(gatewayName);
      }
      return this;
   }
   virtual JString getStoreName()
   {
        return this.storeName;
   }
   virtual void setStoreName(JString storeName)
   {
        this.storeName = storeName;
   }
   virtual JString getName()
   {
        return this.name;
   }
   virtual void setName(JString name)
   {
        this.name = name;
   }
   virtual JString toString()
   {
      CommonSeps jtemp1;
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(JR_classOf(class(PaymentGatewayPrimaryKey)).getName());
        stringBuffer.append(JR_classOf(class(StoreFront)).getName());
        stringBuffer.append(JR_lit(" ="));
        stringBuffer.append(this.getStoreName());
        jtemp1 = CommonSeps_getInstance();
        stringBuffer.append(jtemp1.SPACE);
        stringBuffer.append(JR_classOf(class(PaymentGateway)).getName());
        stringBuffer.append(JR_lit("="));
        stringBuffer.append(this.getName());
        return stringBuffer.toString();
   }
};


void PaymentGatewayPrimaryKey_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


