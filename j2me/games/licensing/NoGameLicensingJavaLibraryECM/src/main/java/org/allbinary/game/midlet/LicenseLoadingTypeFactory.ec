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
// package org.allbinary.game.midlet
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LicenseLoadingType"

public class LicenseLoadingTypeFactory : JObject
{
public:
   LicenseLoadingType INITIAL_LOADING;
   LicenseLoadingType GAME_START;
   LicenseLoadingType LOGIN;
   LicenseLoadingType OTHER;

   void jfields_LicenseLoadingTypeFactory()
   {
    this.INITIAL_LOADING = (LicenseLoadingType { }).jinit_LicenseLoadingType_1(JR_lit("Initial Loading"));
    this.GAME_START = (LicenseLoadingType { }).jinit_LicenseLoadingType_1(JR_lit("Game Start"));
    this.LOGIN = (LicenseLoadingType { }).jinit_LicenseLoadingType_1(JR_lit("Login"));
    this.OTHER = (LicenseLoadingType { }).jinit_LicenseLoadingType_1(JR_lit("Other/Usually The First Non Demo Level"));
   }

   LicenseLoadingTypeFactory jinit_LicenseLoadingTypeFactory_0()
   {
      jinit_JObject_0();
      jfields_LicenseLoadingTypeFactory();
      return this;
   }
};

LicenseLoadingTypeFactory LicenseLoadingTypeFactory_instance;

void LicenseLoadingTypeFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   LicenseLoadingTypeFactory_instance = (LicenseLoadingTypeFactory { }).jinit_LicenseLoadingTypeFactory_0();
}

LicenseLoadingTypeFactory LicenseLoadingTypeFactory_getIntance()
{
        return (LicenseLoadingTypeFactory_jclinit(), LicenseLoadingTypeFactory_instance);
}


