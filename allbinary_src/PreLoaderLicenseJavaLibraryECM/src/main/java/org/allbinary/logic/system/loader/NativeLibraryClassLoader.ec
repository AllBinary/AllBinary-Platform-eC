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
// package org.allbinary.logic.system.loader
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class NativeLibraryClassLoader : ClassLoader
{
public:
   JString message;

   void jfields_NativeLibraryClassLoader()
   {
    this.message = JR_lit("This Class Loader Does Not Load Classes - Only For Loading and Unloading of Native Libraries");
   }
   NativeLibraryClassLoader jinit_NativeLibraryClassLoader_1(ClassLoader parent)
   {
      {
        jinit_ClassLoader_1(parent);
        jfields_NativeLibraryClassLoader();
      }
      return this;
   }
};


void NativeLibraryClassLoader_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


