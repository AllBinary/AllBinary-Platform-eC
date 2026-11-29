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
import "TenderType"

public class TenderTypeFactory : JObject
{
public:
   TenderType CREDITCARD;
   TenderType CHECK;
   TenderType ACH;

   void jfields_TenderTypeFactory()
   {
    this.CREDITCARD = (TenderType { }).jinit_TenderType_1(JR_lit("Credit Card"));
    this.CHECK = (TenderType { }).jinit_TenderType_1(JR_lit("Check"));
    this.ACH = (TenderType { }).jinit_TenderType_1(JR_lit("Ach"));
   }

   TenderTypeFactory jinit_TenderTypeFactory_0()
   {
      jinit_JObject_0();
      jfields_TenderTypeFactory();
      return this;
   }
};

TenderTypeFactory TenderTypeFactory_instance;

void TenderTypeFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   TenderTypeFactory_instance = (TenderTypeFactory { }).jinit_TenderTypeFactory_0();
}

TenderTypeFactory TenderTypeFactory_getInstance()
{
        return (TenderTypeFactory_jclinit(), TenderTypeFactory_instance);
}


