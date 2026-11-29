/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
// package org.allbinary.device
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "OpenGLESGraphicsFactory"

public class OpenGLESGraphicsCompositeFactory : JObject
{
public:
   OpenGLESGraphicsFactory openGLESGraphicsFactory;

   void jfields_OpenGLESGraphicsCompositeFactory()
   {
    this.openGLESGraphicsFactory = (OpenGLESGraphicsFactory { }).jinit_OpenGLESGraphicsFactory_0();
   }

   OpenGLESGraphicsCompositeFactory jinit_OpenGLESGraphicsCompositeFactory_0()
   {
      jinit_JObject_0();
      jfields_OpenGLESGraphicsCompositeFactory();
      return this;
   }
   virtual void set_(OpenGLESGraphicsFactory openGLESGraphicsFactory)
   {
        this.openGLESGraphicsFactory = openGLESGraphicsFactory;
   }
   virtual OpenGLESGraphicsFactory get_()
   {
        return this.openGLESGraphicsFactory;
   }
};

OpenGLESGraphicsCompositeFactory OpenGLESGraphicsCompositeFactory_instance;

void OpenGLESGraphicsCompositeFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   OpenGLESGraphicsCompositeFactory_instance = (OpenGLESGraphicsCompositeFactory { }).jinit_OpenGLESGraphicsCompositeFactory_0();
}

OpenGLESGraphicsCompositeFactory OpenGLESGraphicsCompositeFactory_getInstance()
{
        return (OpenGLESGraphicsCompositeFactory_jclinit(), OpenGLESGraphicsCompositeFactory_instance);
}


