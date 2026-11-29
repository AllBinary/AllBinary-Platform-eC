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
// package org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.echo.response
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class EchoResponseTypeThreeData : JObject
{
public:
   EchoResponseTypeThreeData jinit_EchoResponseTypeThreeData_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};

JString EchoResponseTypeThreeData_NAME;

void EchoResponseTypeThreeData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   EchoResponseTypeThreeData_NAME = JR_lit("ECHOTYPE3");
}


