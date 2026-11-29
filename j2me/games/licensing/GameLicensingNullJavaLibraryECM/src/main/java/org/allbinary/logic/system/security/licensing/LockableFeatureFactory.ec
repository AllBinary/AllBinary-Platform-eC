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
// package org.allbinary.logic.system.security.licensing
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BasicArrayListD"
import "BasicArrayList"

public class LockableFeatureFactory : JObject
{
public:
   BasicArrayList list;

   void jfields_LockableFeatureFactory()
   {
    this.list = (BasicArrayListD { }).jinit_BasicArrayListD_0();
   }

   LockableFeatureFactory jinit_LockableFeatureFactory_0()
   {
      jinit_JObject_0();
      jfields_LockableFeatureFactory();
      return this;
   }
   virtual BasicArrayList getList()
   {
        return this.list;
   }
};

LockableFeatureFactory LockableFeatureFactory_instance;

void LockableFeatureFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   LockableFeatureFactory_instance = (LockableFeatureFactory { }).jinit_LockableFeatureFactory_0();
}

LockableFeatureFactory LockableFeatureFactory_getInstance()
{
        return (LockableFeatureFactory_jclinit(), LockableFeatureFactory_instance);
}


