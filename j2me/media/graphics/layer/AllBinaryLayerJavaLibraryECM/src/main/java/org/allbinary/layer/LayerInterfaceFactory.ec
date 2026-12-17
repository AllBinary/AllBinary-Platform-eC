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
// package org.allbinary.layer
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "BasicArrayListUtil"
import "BasicArrayList"
import "BasicArrayListD"
import "CommonStrings"
import "StringMaker"
import "StringUtil"
import "Layer"
import "LayerInterfaceFactoryInterface"
import "AllBinaryLayer"
import "ABHashtable"

public class LayerInterfaceFactory : JObject
{
public:
   LogUtil logUtil;
   BasicArrayList list;
   JString HASHTABLE_LABEL;

   void jfields_LayerInterfaceFactory()
   {
      BasicArrayListUtil jtemp1;
    this.logUtil = LogUtil_getInstance();
    jtemp1 = BasicArrayListUtil_getInstance();
    this.list = jtemp1.getImmutableInstance();
    this.HASHTABLE_LABEL = JR_lit("Hashtable: ");
   }

   LayerInterfaceFactory jinit_LayerInterfaceFactory_0()
   {
      jinit_JObject_0();
      jfields_LayerInterfaceFactory();
      return this;
   }
   virtual void init()
   {
        this.list = (BasicArrayListD { }).jinit_BasicArrayListD_0();
   }
   virtual AllBinaryLayer getNexInstance(ABHashtable hashtable, int x, int y, int z)
   {
      StringMaker jtemp2;
      StringMaker jtemp3;
      StringMaker jtemp4;
      StringUtil jtemp5;
        CommonStrings commonStrings;
        Integer typeInteger;
        JObject layerInterfaceFactoryInterface;
        commonStrings = CommonStrings_getInstance();
        jtemp5 = StringUtil_getInstance();
        jtemp4 = (StringMaker { }).jinit_StringMaker_0();
        jtemp3 = jtemp4.append(this.HASHTABLE_LABEL);
        jtemp2 = jtemp3.append(jtemp5.toString1(hashtable));
        this.logUtil.putF(jtemp2.toString(), this, commonStrings.GET_INSTANCE);
        typeInteger = ((Integer)(hashtable.get_(((JObject)((Layer_jclinit(), Layer_ID))))));
        layerInterfaceFactoryInterface = ((JObject)(this.list.objectArray[JR_index((void *)(this.list.objectArray), typeInteger.intValue() - 1)]));
        return ((AllBinaryLayer)((void * (*)(void *, void *, int, int, int))JR_method(layerInterfaceFactoryInterface, "getNextInstance"))(layerInterfaceFactoryInterface, hashtable, x, y, z));
   }
   virtual void add(JObject layerInterfaceFactoryInterface)
   {
        this.list.add(layerInterfaceFactoryInterface);
   }
};

LayerInterfaceFactory LayerInterfaceFactory_SINGLETON;

void LayerInterfaceFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   LayerInterfaceFactory_SINGLETON = (LayerInterfaceFactory { }).jinit_LayerInterfaceFactory_0();
}

LayerInterfaceFactory LayerInterfaceFactory_getInstance()
{
        return (LayerInterfaceFactory_jclinit(), LayerInterfaceFactory_SINGLETON);
}


