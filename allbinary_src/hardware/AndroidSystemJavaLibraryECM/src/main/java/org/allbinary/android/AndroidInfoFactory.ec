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
// package org.allbinary.android
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "Build"

public class AndroidInfoFactory : JObject
{
public:
   int version;

   void jfields_AndroidInfoFactory()
   {
    this.version = Integer_parseInt_1(Build_VERSION.SDK);
   }

   AndroidInfoFactory jinit_AndroidInfoFactory_0()
   {
      jinit_JObject_0();
      jfields_AndroidInfoFactory();
      return this;
   }
   virtual int getVersion()
   {
        return this.version;
   }
};

AndroidInfoFactory AndroidInfoFactory_instance;

void AndroidInfoFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   AndroidInfoFactory_instance = (AndroidInfoFactory { }).jinit_AndroidInfoFactory_0();
}

AndroidInfoFactory AndroidInfoFactory_getInstance()
{
        return (AndroidInfoFactory_jclinit(), AndroidInfoFactory_instance);
}


