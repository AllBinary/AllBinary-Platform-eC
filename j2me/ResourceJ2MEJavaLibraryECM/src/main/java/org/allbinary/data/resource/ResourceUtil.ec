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
import "CommonStrings"
import "InputStream"
import "StringMaker"
import "CommonSeps"

//J2ME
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
      CommonStrings jtemp1;
        jtemp1 = CommonStrings_getInstance();
        this.logUtil.putF(jtemp1.NOT_IMPLEMENTED, this, JR_lit("setLoadingPaths"));
   }
   virtual InputStream getResourceAsStream(JString resource)
   {
      StringMaker jtemp5;
      StringMaker jtemp6;
      StringMaker jtemp8;
      StringMaker jtemp9;
      StringMaker jtemp10;
      CommonSeps jtemp12;
      StringMaker jtemp13;
      StringMaker jtemp14;
      StringMaker jtemp15;
      StringMaker jtemp17;
      StringMaker jtemp18;
      StringMaker jtemp19;
      StringMaker jtemp21;
      StringMaker jtemp22;
      StringMaker jtemp23;
      StringMaker jtemp25;
      StringMaker jtemp26;
      StringMaker jtemp27;
      StringMaker jtemp29;
      StringMaker jtemp30;
        InputStream inputStream;
        
        inputStream = JR_getClass(resource).getResourceAsStream(resource);
        if (inputStream == null) {
            inputStream = this.getResourceAsStreamAtStart(resource, 2);
            if (inputStream == null) {
                inputStream = this.getResourceAsStreamAtStart(resource, 1);
                if (inputStream == null) {
                    StringMaker stringMaker;
                    int index;
                    JString resourcePath;
                    stringMaker = (StringMaker { }).jinit_StringMaker_0();
                    index = resource.lastIndexOfChar_1(((uint16) '/'));
                    resourcePath = resource.substring_1(index + 1);
                    
                    inputStream = JR_getClass(resource).getResourceAsStream(resourcePath);
                    if (inputStream == null) {
                        resourcePath = resource.substring_1(index);
                        
                        inputStream = JR_getClass(resource).getResourceAsStream(resourcePath);
                        if (inputStream == null) {
                            JString RES;
                            RES = JR_lit("res");
                            jtemp6 = stringMaker.append(RES);
                            jtemp5 = jtemp6.append(resource.substring_1(index));
                            resourcePath = jtemp5.toString();
                            
                            inputStream = JR_getClass(resource).getResourceAsStream(resourcePath);
                            if (inputStream == null) {
                                JString COLON;
                                stringMaker.delete_(0, stringMaker.length());
                                jtemp10 = stringMaker.append(JR_lit("/"));
                                jtemp9 = jtemp10.append(RES);
                                jtemp8 = jtemp9.append(resource.substring_1(index));
                                resourcePath = jtemp8.toString();
                                
                                inputStream = JR_getClass(resource).getResourceAsStream(resourcePath);
                                jtemp12 = CommonSeps_getInstance();
                                COLON = jtemp12.COLON;
                                if (inputStream == null) {
                                    stringMaker.delete_(0, stringMaker.length());
                                    jtemp15 = stringMaker.append(RES);
                                    jtemp14 = jtemp15.append(COLON);
                                    jtemp13 = jtemp14.append(resource.substring_1(index));
                                    resourcePath = jtemp13.toString();
                                    
                                    inputStream = JR_getClass(resource).getResourceAsStream(resourcePath);
                                    if (inputStream == null) {
                                        stringMaker.delete_(0, stringMaker.length());
                                        jtemp19 = stringMaker.append(RES);
                                        jtemp18 = jtemp19.append(COLON);
                                        jtemp17 = jtemp18.append(resource.substring_1(index + 1));
                                        resourcePath = jtemp17.toString();
                                        
                                        inputStream = JR_getClass(resource).getResourceAsStream(resourcePath);
                                        if (inputStream == null) {
                                            JString RESOURCE_STRING;
                                            RESOURCE_STRING = JR_lit("resource");
                                            stringMaker.delete_(0, stringMaker.length());
                                            jtemp23 = stringMaker.append(RESOURCE_STRING);
                                            jtemp22 = jtemp23.append(COLON);
                                            jtemp21 = jtemp22.append(resource.substring_1(index));
                                            resourcePath = jtemp21.toString();
                                            
                                            inputStream = JR_getClass(resource).getResourceAsStream(resourcePath);
                                            if (inputStream == null) {
                                                stringMaker.delete_(0, stringMaker.length());
                                                jtemp27 = stringMaker.append(RESOURCE_STRING);
                                                jtemp26 = jtemp27.append(COLON);
                                                jtemp25 = jtemp26.append(resource.substring_1(index + 1));
                                                resourcePath = jtemp25.toString();
                                                
                                                inputStream = JR_getClass(resource).getResourceAsStream(resourcePath);
                                                if (inputStream == null) {
                                                    stringMaker.delete_(0, stringMaker.length());
                                                    jtemp30 = stringMaker.append(JR_lit("Unable to obtain: "));
                                                    jtemp29 = jtemp30.append(resource);
                                                    JR_throw((Exception { }).jinit_Exception_1(jtemp29.toString()));
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        return inputStream;
   }
   InputStream getResourceAsStreamAtStart(JString resource, int startIndex)
   {
      CommonSeps jtemp31;
        StringMaker stringMaker;
        int index;
        JString resourcePath;
        InputStream inputStream;
        stringMaker = (StringMaker { }).jinit_StringMaker_0();
        jtemp31 = CommonSeps_getInstance();
        index = resource.indexOf_1(jtemp31.COLON);
        resourcePath = resource.substring_1(index + startIndex);
        
        inputStream = JR_getClass(resource).getResourceAsStream(resourcePath);
        if (inputStream != null) {
            return inputStream;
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


