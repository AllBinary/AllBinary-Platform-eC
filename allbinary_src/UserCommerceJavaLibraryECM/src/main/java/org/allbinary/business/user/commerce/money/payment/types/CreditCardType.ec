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

public class CreditCardType : JObject
{
public:
   JString name;
   CreditCardType jinit_CreditCardType_1(JString cardType)
   {
      jinit_JObject_0();
      {
        this.name = cardType;
      }
      return this;
   }
   virtual JString toString()
   {
        return this.name;
   }
};

int CreditCardType_MAXLEN = 19;

void CreditCardType_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


