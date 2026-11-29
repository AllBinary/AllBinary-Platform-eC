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
import "AuthorizationType"

public class AuthorizationTypeFactory : JObject
{
public:
   AuthorizationType NONE;
   AuthorizationType VOICE;
   AuthorizationType RETINAL;
   AuthorizationType IMAGE;
   AuthorizationType DNA;
   AuthorizationType PRINT;
   AuthorizationType CHIP;

   void jfields_AuthorizationTypeFactory()
   {
    this.NONE = (AuthorizationType { }).jinit_AuthorizationType_1(JR_lit("None"));
    this.VOICE = (AuthorizationType { }).jinit_AuthorizationType_1(JR_lit("Voice"));
    this.RETINAL = (AuthorizationType { }).jinit_AuthorizationType_1(JR_lit("Retinal"));
    this.IMAGE = (AuthorizationType { }).jinit_AuthorizationType_1(JR_lit("Image"));
    this.DNA = (AuthorizationType { }).jinit_AuthorizationType_1(JR_lit("DNA"));
    this.PRINT = (AuthorizationType { }).jinit_AuthorizationType_1(JR_lit("Print"));
    this.CHIP = (AuthorizationType { }).jinit_AuthorizationType_1(JR_lit("Chip"));
   }

   AuthorizationTypeFactory jinit_AuthorizationTypeFactory_0()
   {
      jinit_JObject_0();
      jfields_AuthorizationTypeFactory();
      return this;
   }
};

AuthorizationTypeFactory AuthorizationTypeFactory_instance;

void AuthorizationTypeFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   AuthorizationTypeFactory_instance = (AuthorizationTypeFactory { }).jinit_AuthorizationTypeFactory_0();
}

AuthorizationTypeFactory AuthorizationTypeFactory_getInstance()
{
        return (AuthorizationTypeFactory_jclinit(), AuthorizationTypeFactory_instance);
}


