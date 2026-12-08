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
import "NativeLibraryClassLoader"
import "Constructor"
import "CommonStrings"
import "Method"

public class NativeLibraryHelperWrapper : JObject
{
public:
   JString libraryName;
   ClassLoader loader;
   JObject anyType;
   NativeLibraryHelperWrapper jinit_NativeLibraryHelperWrapper_1(JString libraryName)
   {
      jinit_JObject_0();
      {
        this.setLibraryName(libraryName);
      }
      return this;
   }
   virtual void load()
   {
      JString jtemp1;
        JObject * params;
        JClass * classes;
        JClass myClass;
        Constructor constructor;
        CommonStrings commonStrings;
        Method method;
        params = ((JObject *) JR_newArray(sizeof(JObject), 1));
        params[0] = this.getLibraryName();
        classes = ((JClass *) JR_newArray(sizeof(JClass), 1));
        jtemp1 = this.getLibraryName();
        classes[0] = JR_getClass(jtemp1);
        
        this.loader = (NativeLibraryClassLoader { }).jinit_NativeLibraryClassLoader_1(JR_getClass(this).getClassLoader());
        myClass = this.loader.loadClass(JR_lit("dynamic.NativeLibraryHelper"));
        constructor = myClass.getConstructor((void *)(classes));
        this.anyType = constructor.newInstance((void *)(params));
        commonStrings = CommonStrings_getInstance();
        
        method = JR_getClass(this.anyType).getMethod(commonStrings.LOAD, null);
        method.invoke(this.anyType, null);
   }
   virtual void unload()
   {
        this.anyType = null;
        this.loader = null;
        JR_gc();
        JR_gc();
   }
   virtual JString toString()
   {
        return JR_concat(JR_ofString(JR_lit("Library: ")), JR_ofObject(this.getLibraryName()));
   }
   virtual JString getLibraryName()
   {
        return this.libraryName;
   }
   virtual void setLibraryName(JString libraryName)
   {
        this.libraryName = libraryName;
   }
};


void NativeLibraryHelperWrapper_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


