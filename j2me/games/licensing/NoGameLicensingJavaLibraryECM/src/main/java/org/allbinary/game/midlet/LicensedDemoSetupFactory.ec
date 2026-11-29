/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
import "DemoSetup"

public class LicensedDemoSetupFactory : JObject
{
public:

   LicensedDemoSetupFactory jinit_LicensedDemoSetupFactory_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual DemoSetup getInstance()
   {
        return (DemoSetup { }).jinit_DemoSetup_0();
   }
};


void LicensedDemoSetupFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


