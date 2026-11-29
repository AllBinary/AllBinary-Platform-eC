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
// package bundle.input.automation
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "Map"
import "ServiceReference"
import "Set"
import "Collection"
import "Map_Entry"
import "StringMaker"

public class ServiceReferenceMap : JObject
{
public:
   JObject serviceReference;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "Map") || JObject::jimplements(jname);
   }
   ServiceReferenceMap jinit_ServiceReferenceMap_1(JObject serviceReference)
   {
      jinit_JObject_0();
      {
        this.serviceReference = serviceReference;
      }
      return this;
   }
   virtual int size()
   {
        return -1;
   }
   virtual bool isEmpty()
   {
        return false;
   }
   virtual bool containsKey(JObject key)
   {
        return false;
   }
   virtual bool containsValue(JObject value)
   {
        return false;
   }
   virtual JObject get_(JObject key)
   {
        return ((JObject)((void * (*)(void *, void *))JR_method(this.serviceReference, "getProperty"))(this.serviceReference, ((JString)(key))));
   }
   virtual JObject put(JObject key, JObject value)
   {
        return null;
   }
   virtual JObject remove(JObject key)
   {
        return null;
   }
   virtual void putAll(JObject m)
   {
   }
   virtual void clear()
   {
   }
   virtual JObject keySet()
   {
        JString * keyStringArray;
        keyStringArray = ((JString *)((void * (*)(void *))JR_method(this.serviceReference, "getPropertyKeys"))(this.serviceReference));
        return null;
   }
   virtual JObject values()
   {
        return null;
   }
   virtual JObject entrySet()
   {
        return null;
   }
};


void ServiceReferenceMap_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

JString ServiceReferenceMap_toString1(JObject map)
{
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        return stringBuffer.toString();
}


