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
// package org.allbinary.game.input
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "Init"
import "LogUtil"
import "SmallIntegerSingletonFactory"

public class KeyFactoryInitializer : Init
{
public:
   LogUtil logUtil;

   void jfields_KeyFactoryInitializer()
   {
    this.logUtil = LogUtil_getInstance();
   }

   KeyFactoryInitializer jinit_KeyFactoryInitializer_0()
   {
      jinit_Init_0();
      jfields_KeyFactoryInitializer();
      return this;
   }
   virtual void init()
   {
      SmallIntegerSingletonFactory jtemp1;
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.INIT);
        jtemp1 = SmallIntegerSingletonFactory_getInstance();
        jtemp1.initWithRange(0x2D0, 6);
   }
};


void KeyFactoryInitializer_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


