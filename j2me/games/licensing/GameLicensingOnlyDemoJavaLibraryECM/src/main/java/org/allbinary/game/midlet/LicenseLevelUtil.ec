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

public class LicenseLevelUtil : JObject
{
public:

   LicenseLevelUtil jinit_LicenseLevelUtil_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual int getMaxLevel(int maxLevel, int demoLevel)
   {
        return demoLevel;
   }
};

LicenseLevelUtil LicenseLevelUtil_instance;

void LicenseLevelUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   LicenseLevelUtil_instance = (LicenseLevelUtil { }).jinit_LicenseLevelUtil_0();
}

LicenseLevelUtil LicenseLevelUtil_getInstance()
{
        return (LicenseLevelUtil_jclinit(), LicenseLevelUtil_instance);
}


