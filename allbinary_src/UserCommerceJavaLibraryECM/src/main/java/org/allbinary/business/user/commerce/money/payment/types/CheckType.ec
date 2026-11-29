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

public class CheckType : JObject
{
public:
   JString * types;

   void jfields_CheckType()
   {
    this.types = ((JString *) JR_arrayOfRef(3, JR_lit("Check"), JR_lit("Money Order"), JR_lit("Cashiers Check")));
   }
   CheckType jinit_CheckType_0()
   {
      jinit_JObject_0();
      jfields_CheckType();
      {
      }
      return this;
   }
};


void CheckType_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


