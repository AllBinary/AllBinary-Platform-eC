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
// package org.osgi.framework
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "NullServiceReference"

public class NullServiceReferenceFactory : JObject
{
public:
   NullServiceReference NULL_SERVICE_REFERENCE;

   void jfields_NullServiceReferenceFactory()
   {
    this.NULL_SERVICE_REFERENCE = (NullServiceReference { }).jinit_NullServiceReference_0();
   }

   NullServiceReferenceFactory jinit_NullServiceReferenceFactory_0()
   {
      jinit_JObject_0();
      jfields_NullServiceReferenceFactory();
      return this;
   }
};

NullServiceReferenceFactory NullServiceReferenceFactory_instance;

void NullServiceReferenceFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   NullServiceReferenceFactory_instance = (NullServiceReferenceFactory { }).jinit_NullServiceReferenceFactory_0();
}

NullServiceReferenceFactory NullServiceReferenceFactory_getInstance()
{
        return (NullServiceReferenceFactory_jclinit(), NullServiceReferenceFactory_instance);
}


