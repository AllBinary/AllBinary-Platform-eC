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
// package org.allbinary.image.opengles
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BasicArrayListD"
import "BasicArrayList"
import "Image"

public class OpenGLESImageExclusionUtil : JObject
{
public:
   BasicArrayList list;

   void jfields_OpenGLESImageExclusionUtil()
   {
    this.list = (BasicArrayListD { }).jinit_BasicArrayListD_0();
   }

   OpenGLESImageExclusionUtil jinit_OpenGLESImageExclusionUtil_0()
   {
      jinit_JObject_0();
      jfields_OpenGLESImageExclusionUtil();
      return this;
   }
   virtual bool isCustomScaling(Image image)
   {
        return false;
   }
};

OpenGLESImageExclusionUtil OpenGLESImageExclusionUtil_instance;

void OpenGLESImageExclusionUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   OpenGLESImageExclusionUtil_instance = (OpenGLESImageExclusionUtil { }).jinit_OpenGLESImageExclusionUtil_0();
}

OpenGLESImageExclusionUtil OpenGLESImageExclusionUtil_getInstance()
{
        return (OpenGLESImageExclusionUtil_jclinit(), OpenGLESImageExclusionUtil_instance);
}


