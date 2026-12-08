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
import "LogUtil"
import "StringUtil"
import "InputStream"
import "StringMaker"
import "FileInputStream"
import "StreamUtil"
import "ByteArrayOutputStream"
import "ByteArrayInputStream"

//J2SE - PC
public class ResourceUtil : JObject
{
public:
   LogUtil logUtil;
   JString path;
   JString ext;

   void jfields_ResourceUtil()
   {
      StringUtil jtemp1;
      StringUtil jtemp2;
    this.logUtil = LogUtil_getInstance();
    jtemp1 = StringUtil_getInstance();
    this.path = jtemp1.EMPTY_STRING;
    jtemp2 = StringUtil_getInstance();
    this.ext = jtemp2.EMPTY_STRING;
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
        this.path = path;
        this.ext = ext;
   }
   virtual void setClassLoader(ClassLoader classLoader)
   {
   }
   virtual InputStream getResourceAsStream(JString resource)
   {
      StringMaker jtemp3;
      StringMaker jtemp4;
      StringMaker jtemp5;
        InputStream inputStream;
        inputStream = this.getResourceAsStreamAtStart(resource, 2);
        if (inputStream == null) {
            inputStream = this.getResourceAsStreamAtStart(resource, 1);
            if (inputStream == null) {
                jtemp5 = (StringMaker { }).jinit_StringMaker_0();
                jtemp4 = jtemp5.append(JR_lit("Unable to obtain: "));
                jtemp3 = jtemp4.append(resource);
                JR_throw((Exception { }).jinit_Exception_1(jtemp3.toString()));
            }
        }
        return inputStream;
   }
   InputStream getResourceAsStreamAtStart(JString resource, int startIndex)
   {
      StringMaker jtemp6;
      StringMaker jtemp7;
      StringMaker jtemp8;
      StringMaker jtemp9;
      StreamUtil jtemp10;
        InputStream inputStream;
        jtemp9 = (StringMaker { }).jinit_StringMaker_0();
        jtemp8 = jtemp9.append(this.path);
        jtemp7 = jtemp8.append(resource);
        jtemp6 = jtemp7.append(this.ext);
        inputStream = (FileInputStream { }).jinit_FileInputStream_1(jtemp6.toString());
        if (inputStream != null) {
            char * byteArray;
            byteArray = ((char *) JR_newArray(sizeof(char), inputStream.available()));
            jtemp10 = StreamUtil_getInstance();
            jtemp10.getByteArray(inputStream, (ByteArrayOutputStream { }).jinit_ByteArrayOutputStream_0(), (void *)(byteArray));
            return (ByteArrayInputStream { }).jinit_ByteArrayInputStream_1((void *)(byteArray));
        }
        return inputStream;
   }
   virtual void addResource(JString resource, Integer value)
   {
   }
};

ResourceUtil ResourceUtil_instance;

void ResourceUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ResourceUtil_instance = (ResourceUtil { }).jinit_ResourceUtil_0();
}

ResourceUtil ResourceUtil_getInstance()
{
        return (ResourceUtil_jclinit(), ResourceUtil_instance);
}


