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
import "TransactionType"

public class TransactionTypeFactory : JObject
{
public:
   TransactionType SALE;
   TransactionType CREDIT;
   TransactionType AUTHORIZATION;
   TransactionType DELAYEDCAPTURE;
   TransactionType VOID;
   TransactionType INQUIRY;

   void jfields_TransactionTypeFactory()
   {
    this.SALE = (TransactionType { }).jinit_TransactionType_1(JR_lit("Sale"));
    this.CREDIT = (TransactionType { }).jinit_TransactionType_1(JR_lit("Credit"));
    this.AUTHORIZATION = (TransactionType { }).jinit_TransactionType_1(JR_lit("Authorization"));
    this.DELAYEDCAPTURE = (TransactionType { }).jinit_TransactionType_1(JR_lit("Delayed Capture"));
    this.VOID = (TransactionType { }).jinit_TransactionType_1(JR_lit("Void"));
    this.INQUIRY = (TransactionType { }).jinit_TransactionType_1(JR_lit("Inquiry"));
   }

   TransactionTypeFactory jinit_TransactionTypeFactory_0()
   {
      jinit_JObject_0();
      jfields_TransactionTypeFactory();
      return this;
   }
};

TransactionTypeFactory TransactionTypeFactory_instance;

void TransactionTypeFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   TransactionTypeFactory_instance = (TransactionTypeFactory { }).jinit_TransactionTypeFactory_0();
}

TransactionTypeFactory TransactionTypeFactory_getInstance()
{
        return (TransactionTypeFactory_jclinit(), TransactionTypeFactory_instance);
}


