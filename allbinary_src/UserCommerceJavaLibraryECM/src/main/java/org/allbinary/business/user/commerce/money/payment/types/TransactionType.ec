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

public class TransactionType : JObject
{
public:
   JString name;
   TransactionType jinit_TransactionType_1(JString name)
   {
      jinit_JObject_0();
      {
        this.name = name;
      }
      return this;
   }
   virtual bool isEqual(TransactionType transactionType)
   {
      JString jtemp1;
        jtemp1 = this.toString();
        if (jtemp1.compareTo(transactionType.toString()) == 0) {
            return true;
        } else {
            return false;
        }
   }
   virtual JString toString()
   {
        return this.name;
   }
};


void TransactionType_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


