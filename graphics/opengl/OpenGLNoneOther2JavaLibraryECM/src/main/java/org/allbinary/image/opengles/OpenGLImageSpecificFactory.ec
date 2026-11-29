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
// package org.allbinary.image.opengles
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class OpenGLImageSpecificFactory : JObject
{
public:
   bool updating;

   void jfields_OpenGLImageSpecificFactory()
   {
    this.updating = false;
   }

   OpenGLImageSpecificFactory jinit_OpenGLImageSpecificFactory_0()
   {
      jinit_JObject_0();
      jfields_OpenGLImageSpecificFactory();
      return this;
   }
};

OpenGLImageSpecificFactory OpenGLImageSpecificFactory_instance;

void OpenGLImageSpecificFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   OpenGLImageSpecificFactory_instance = (OpenGLImageSpecificFactory { }).jinit_OpenGLImageSpecificFactory_0();
}

OpenGLImageSpecificFactory OpenGLImageSpecificFactory_getInstance()
{
        return (OpenGLImageSpecificFactory_jclinit(), OpenGLImageSpecificFactory_instance);
}


