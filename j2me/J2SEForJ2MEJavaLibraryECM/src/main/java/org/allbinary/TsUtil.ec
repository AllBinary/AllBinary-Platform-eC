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
// package org.allbinary
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "RecordStore"
import "NullUtil"
import "RecordStoreNotOpenException"
import "InvalidRecordIDException"
import "RecordStoreException"
import "Form"
import "Displayable"

//J2SE
public class TsUtil : JObject
{
public:

   TsUtil jinit_TsUtil_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual double longBitsToDouble(int64 bits)
   {
        return Double_longBitsToDouble(bits);
   }
   virtual float intBitsToFloat(int bits)
   {
        return Float_intBitsToFloat(bits);
   }
   virtual int hashCode1(JObject anyType)
   {
        return anyType.hashCode();
   }
   virtual void waitFor(JObject any, int64 timeoutMillis)
   {
        JObject anyType;
        anyType = ((JObject)(any));
        JR_wait((JObject)(void *)(anyType));
   }
   virtual char * getRecord(JObject anyType, int recordId)
   {
      NullUtil jtemp1;
        RecordStore recordStore;
        char * data;
        recordStore = ((RecordStore)(anyType));
        data = null;
        JR_monitorEnter((JObject)(void *)(this));
        {
            data = ((char *) JR_newArray(sizeof(char), recordStore.getRecordSize_1_int(recordId)));
            recordStore.getRecord_3(recordId, (void *)(data), 0);
        }
        JR_monitorExit((JObject)(void *)(this));
        jtemp1 = NullUtil_getInstance();
        return (JR_len(data) < 1 ? jtemp1.NULL_BYTE_ARRAY : data);
   }
   virtual int compareTo(JString a, JString b)
   {
        return a.compareTo(b);
   }
   virtual bool equalIgnoreCase(JString a, JString b)
   {
        return a.equalsIgnoreCase(b);
   }
   virtual bool equalsNotstring(JObject anyType, JObject object2)
   {
        return anyType.equals(object2);
   }
   virtual ClassLoader getClassClassLoader(JObject anyType)
   {
        
        return JR_getClass(anyType).getClassLoader();
   }
   virtual int toNumberFromChar(uint16 value)
   {
        return ((int) value);
   }
   virtual int toNumber(int value)
   {
        return value;
   }
   virtual char * getByteArray(JString string)
   {
        return string.getBytes();
   }
   virtual bool isItemListener(Displayable owner)
   {
        if (JR_isA(owner, class(Form))) {
            return true;
        } else {
            return false;
        }
   }
   virtual void gc()
   {
        JR_gc();
   }
};

TsUtil TsUtil_instance;

void TsUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   TsUtil_instance = (TsUtil { }).jinit_TsUtil_0();
}

TsUtil TsUtil_getInstance()
{
        return (TsUtil_jclinit(), TsUtil_instance);
}


