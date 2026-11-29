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
import "NullUtil"
import "StdUtil"
import "ABHashtable"
import "CommonStrings"
import "Context"
import "Activity"
import "DebugFactory"
import "NoDebug"
import "PreLogUtil"
import "StringMaker"
import "CommonSeps"
import "ForcedLogUtil"
import "HashtableUtil"
import "Resources"
import "InputStream"

//Android
public class ResourceUtil : JObject
{
public:
   LogUtil logUtil;
   JObject context;
   JObject resources;
   ABHashtable hashMap;

   void jfields_ResourceUtil()
   {
      NullUtil jtemp1;
      NullUtil jtemp2;
      StdUtil jtemp3;
    this.logUtil = LogUtil_getInstance();
    jtemp1 = NullUtil_getInstance();
    this.context = jtemp1.NULL_OBJECT;
    jtemp2 = NullUtil_getInstance();
    this.resources = jtemp2.NULL_OBJECT;
    jtemp3 = StdUtil_getInstance();
    this.hashMap = jtemp3.createHashtable();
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
      CommonStrings jtemp4;
        jtemp4 = CommonStrings_getInstance();
        this.logUtil.putF(jtemp4.NOT_IMPLEMENTED, this, JR_lit("setLoadingPaths"));
   }
   virtual Context getContext()
   {
        return ((Context)(this.context));
   }
   virtual void setContextFromActivity(Activity activity)
   {
        this.context = activity;
   }
   virtual void setContext(Context aContext)
   {
        this.context = aContext;
   }
   virtual Integer getResourceId(JString resource)
   {
      StringMaker jtemp5;
      StringMaker jtemp6;
      StringMaker jtemp7;
      StringMaker jtemp8;
      CommonSeps jtemp9;
        Integer value;
        value = ((Integer)(this.hashMap.get_(resource)));
        if (DebugFactory_getInstance() != NoDebug_getInstance()) {
            jtemp9 = CommonSeps_getInstance();
            jtemp8 = (StringMaker { }).jinit_StringMaker_0();
            jtemp7 = jtemp8.append(resource);
            jtemp6 = jtemp7.append(jtemp9.COLON);
            jtemp5 = jtemp6.append(value.toString());
            PreLogUtil_put(jtemp5.toString(), this, JR_lit("getResourceId"));
        }
        return value;
   }
   virtual void addResource(JString resource, Integer value)
   {
      StringMaker jtemp10;
      StringMaker jtemp11;
      StringMaker jtemp12;
      StringMaker jtemp13;
      CommonSeps jtemp14;
      StringMaker jtemp15;
      StringMaker jtemp16;
      StringMaker jtemp17;
        if (DebugFactory_getInstance() != NoDebug_getInstance()) {
            jtemp14 = CommonSeps_getInstance();
            jtemp13 = (StringMaker { }).jinit_StringMaker_0();
            jtemp12 = jtemp13.append(resource);
            jtemp11 = jtemp12.append(jtemp14.COLON);
            jtemp10 = jtemp11.append(value.toString());
            PreLogUtil_put(jtemp10.toString(), this, JR_lit("addResource"));
            if (this.containsDuplicate(resource, value)) {
                jtemp17 = (StringMaker { }).jinit_StringMaker_0();
                jtemp16 = jtemp17.append(JR_lit("Found Duplicate Resource: "));
                jtemp15 = jtemp16.append(resource);
                ForcedLogUtil_log(jtemp15.toString(), this);
            }
        }
        this.hashMap.put_2_ObjectObject(resource, value);
   }
   bool containsDuplicate(JString resource, Integer value)
   {
      HashtableUtil jtemp18;
      int jtemp19;
        JObject * objectArray;
        jtemp18 = HashtableUtil_getInstance();
        objectArray = jtemp18.getKeysAsArray(this.hashMap);
        index--; jtemp19 = index;
        { int index; for (index = JR_len(objectArray); jtemp19 >= 0; ) {
            Integer integer;
            integer = ((Integer)(this.hashMap.get_(((JObject)(objectArray[index])))));
            if (resource != objectArray[index]) {
                if (value != integer) {
                    if (value.intValue() == integer.intValue()) {
                        return true;
                    }
                }
            }
        } }
        return false;
   }
   virtual void setResources(Resources resources)
   {
      StringMaker jtemp20;
      StringMaker jtemp21;
      StringMaker jtemp22;
        
        jtemp22 = (StringMaker { }).jinit_StringMaker_0();
        jtemp21 = jtemp22.append(JR_lit("Resource Loader: "));
        jtemp20 = jtemp21.append(JR_getClass(resources).getName());
        this.logUtil.putF(jtemp20.toString(), this, JR_lit("setResources"));
        this.resources = resources;
   }
   virtual InputStream getResourceAsStream(JString resource)
   {
        Integer integer;
        int id;
        Resources resources;
        InputStream inputStream;
        integer = ((Integer)(this.hashMap.get_(resource)));
        id = integer.intValue();
        resources = (((Resources)(this.resources)));
        inputStream = resources.openRawResource(id);
        if (inputStream != null) {
            return inputStream;
        }
        return inputStream;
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


