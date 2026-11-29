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
// package org.allbinary.data.resource
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "NullUtil"
import "LogUtil"
import "CommonStrings"
import "StringMaker"
import "InputStream"
import "CommonSeps"

//J2SE - J2ME
public class ResourceUtil : JObject
{
public:
   LogUtil logUtil;

   void jfields_ResourceUtil()
   {
    this.logUtil = LogUtil_getInstance();
   }
   ResourceUtil jinit_ResourceUtil_0()
   {
      jinit_JObject_0();
      jfields_ResourceUtil();
      {
      }
      return this;
   }
   virtual void setLoadingPaths(JString path, JString ext)
   {
      CommonStrings jtemp2;
        jtemp2 = CommonStrings_getInstance();
        this.logUtil.putF(jtemp2.NOT_IMPLEMENTED, this, JR_lit("setLoadingPaths"));
   }
   virtual void setClassLoader(ClassLoader classLoader)
   {
      StringMaker jtemp3;
      StringMaker jtemp4;
      StringMaker jtemp5;
        
        jtemp5 = (StringMaker { }).jinit_StringMaker_0();
        jtemp4 = jtemp5.append(JR_lit("Resource Loader: "));
        jtemp3 = jtemp4.append(JR_getClass(classLoader).getName());
        this.logUtil.putF(jtemp3.toString(), this, JR_lit("setClassLoader"));
        ResourceUtil_classLoader = classLoader;
   }
   virtual InputStream getResourceAsStream(JString resource)
   {
      StringMaker jtemp7;
      StringMaker jtemp8;
      StringMaker jtemp9;
        InputStream inputStream;
        inputStream = this.getResourceAsStreamAtStart(resource, 2);
        if (inputStream == null) {
            inputStream = this.getResourceAsStreamAtStart(resource, 1);
            if (inputStream == null) {
                jtemp9 = (StringMaker { }).jinit_StringMaker_0();
                jtemp8 = jtemp9.append(JR_lit("Unable to obtain: "));
                jtemp7 = jtemp8.append(resource);
                JR_throw((Exception { }).jinit_Exception_1(jtemp7.toString()));
            }
        }
        return inputStream;
   }
   InputStream getResourceAsStreamAtStart(JString resource, int startIndex)
   {
        CommonSeps commonSeps;
        int index;
        JString resourcePath;
        InputStream inputStream;
        ClassLoader classLoader;
        commonSeps = CommonSeps_getInstance();
        index = resource.indexOf_1(commonSeps.COLON);
        resourcePath = resource.substring_1(index + startIndex);
        
        inputStream = JR_getClass(resource).getResourceAsStream(resourcePath);
        if (inputStream != null) {
            return inputStream;
        }
        classLoader = ((ClassLoader)((ResourceUtil_jclinit(), ResourceUtil_classLoader)));
        inputStream = classLoader.getResourceAsStream(resourcePath);
        if (inputStream != null) {
            return inputStream;
        }
        
        
        inputStream = Thread_currentThread().getContextClassLoader().getResourceAsStream(resourcePath);
        if (inputStream != null) {
            return inputStream;
        }
        return inputStream;
   }
   virtual void addResource(JString resource, Integer value)
   {
   }
};

JObject ResourceUtil_classLoader;
ResourceUtil ResourceUtil_instance;

void ResourceUtil_jclinit()
{
   static bool jdone = false;
      NullUtil jtemp1;
   if (jdone) return;
   jdone = true;
   jtemp1 = NullUtil_getInstance();
    
   ResourceUtil_classLoader = jtemp1.NULL_OBJECT;
   
   ResourceUtil_instance = (ResourceUtil { }).jinit_ResourceUtil_0();
}

ResourceUtil ResourceUtil_getInstance()
{
        return (ResourceUtil_jclinit(), ResourceUtil_instance);
}


