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
// package org.allbinary.graphics.opengles.shader
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "ShaderManager"

public class ShaderManagerFactory : JObject
{
public:

   ShaderManagerFactory jinit_ShaderManagerFactory_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual ShaderManager create()
   {
        return ShaderManager_getInstance();
   }
};

ShaderManagerFactory ShaderManagerFactory_instance;

void ShaderManagerFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ShaderManagerFactory_instance = (ShaderManagerFactory { }).jinit_ShaderManagerFactory_0();
}

ShaderManagerFactory ShaderManagerFactory_getInstance()
{
        return (ShaderManagerFactory_jclinit(), ShaderManagerFactory_instance);
}


