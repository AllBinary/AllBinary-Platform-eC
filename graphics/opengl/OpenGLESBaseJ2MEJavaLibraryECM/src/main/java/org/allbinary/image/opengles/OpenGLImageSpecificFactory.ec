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
import "OpenGLImageFactory"
import "PreLogUtil"
import "StringMaker"
import "StringUtil"

public class OpenGLImageSpecificFactory : JObject
{
public:
   OpenGLImageFactory imageFactory;
   bool updating;

   void jfields_OpenGLImageSpecificFactory()
   {
    this.imageFactory = (OpenGLImageFactory_jclinit(), OpenGLImageFactory_NULL_OPENGL_IMAGE_FACTORY);
    this.updating = false;
   }

   OpenGLImageSpecificFactory jinit_OpenGLImageSpecificFactory_0()
   {
      jinit_JObject_0();
      jfields_OpenGLImageSpecificFactory();
      return this;
   }
   virtual void setImageFactory(OpenGLImageFactory imageFactory)
   {
      StringMaker jtemp1;
      StringMaker jtemp2;
      StringMaker jtemp3;
      StringUtil jtemp4;
        this.imageFactory = imageFactory;
        jtemp4 = StringUtil_getInstance();
        jtemp3 = (StringMaker { }).jinit_StringMaker_0();
        jtemp2 = jtemp3.append(JR_lit("Selected Image Factory: "));
        jtemp1 = jtemp2.append(jtemp4.toString1(this.imageFactory));
        PreLogUtil_put(jtemp1.toString(), this, JR_lit("setImageFactory"));
   }
   virtual OpenGLImageFactory getImageFactory()
   {
        return this.imageFactory;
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


