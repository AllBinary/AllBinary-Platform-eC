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
// package org.allbinary.data.generator
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "UniqueIdGenerator"
import "StringMaker"
import "URLGLOBALS"
import "PATH_GLOBALS"

public class PaymentGatewayIdGenerator : UniqueIdGenerator
{
public:
   JString IDFILE;

   void jfields_PaymentGatewayIdGenerator()
   {
    this.IDFILE = JR_lit("paymentgatewayId");
   }
   PaymentGatewayIdGenerator jinit_PaymentGatewayIdGenerator_0()
   {
      PATH_GLOBALS jtemp1;
      jinit_UniqueIdGenerator_0();
      jfields_PaymentGatewayIdGenerator();
      {
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(URLGLOBALS_getMainPath());
        jtemp1 = PATH_GLOBALS_getInstance();
        stringBuffer.append(jtemp1.INIT_PATH);
        stringBuffer.append(this.IDFILE);
        stringBuffer.append((UniqueIdGenerator_jclinit(), UniqueIdGenerator_EXT));
        UniqueIdGenerator::setFile(stringBuffer.toString(), this.IDFILE);
      }
      return this;
   }
};


void PaymentGatewayIdGenerator_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


