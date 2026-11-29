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
// package org.allbinary.business.user.commerce.money.payment.types
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "CreditCardType"

public class CreditCardTypeFactory : JObject
{
public:
   CreditCardType VISA;
   CreditCardType MASTERCARD;
   CreditCardType DISCOVER;
   CreditCardType AMERICANEXPRESS;

   void jfields_CreditCardTypeFactory()
   {
    this.VISA = (CreditCardType { }).jinit_CreditCardType_1(JR_lit("Visa"));
    this.MASTERCARD = (CreditCardType { }).jinit_CreditCardType_1(JR_lit("MasterCard"));
    this.DISCOVER = (CreditCardType { }).jinit_CreditCardType_1(JR_lit("Discover"));
    this.AMERICANEXPRESS = (CreditCardType { }).jinit_CreditCardType_1(JR_lit("AMX"));
   }

   CreditCardTypeFactory jinit_CreditCardTypeFactory_0()
   {
      jinit_JObject_0();
      jfields_CreditCardTypeFactory();
      return this;
   }
};

CreditCardTypeFactory CreditCardTypeFactory_instance;

void CreditCardTypeFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   CreditCardTypeFactory_instance = (CreditCardTypeFactory { }).jinit_CreditCardTypeFactory_0();
}

CreditCardTypeFactory CreditCardTypeFactory_getInstance()
{
        return (CreditCardTypeFactory_jclinit(), CreditCardTypeFactory_instance);
}


