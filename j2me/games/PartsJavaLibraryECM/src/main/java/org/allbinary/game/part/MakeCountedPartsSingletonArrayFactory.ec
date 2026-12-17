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
// package org.allbinary.game.part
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
import "CountedPickedUpLayerInterfaceFactoryPool"
import "CountedPickedUpLayerInterfaceFactory"
import "CountedLayerInterfaceFactoryPart"
import "StringMaker"
import "CommonStrings"
import "PartInterface"

public class MakeCountedPartsSingletonArrayFactory : JObject
{
public:
   LogUtil logUtil;
   BasicArrayList list;

   void jfields_MakeCountedPartsSingletonArrayFactory()
   {
      BasicArrayListUtil jtemp1;
    this.logUtil = LogUtil_getInstance();
    jtemp1 = BasicArrayListUtil_getInstance();
    this.list = jtemp1.getImmutableInstance();
   }

   MakeCountedPartsSingletonArrayFactory jinit_MakeCountedPartsSingletonArrayFactory_0()
   {
      jinit_JObject_0();
      jfields_MakeCountedPartsSingletonArrayFactory();
      return this;
   }
   virtual JObject * getUpdated(JObject * partInterfaceArray)
   {
      CountedPickedUpLayerInterfaceFactoryPool jtemp2;
        BasicArrayList countedBasicArrayList;
        CountedPickedUpLayerInterfaceFactory layerInterfaceFactoryInterface;
        int size;
        StringMaker stringBuffer;
        CommonStrings commonStrings;
        JObject * newPartInterfaceArray;
        int newSize;
        this.list = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        { int index; for (index = 0; index < JR_len(partInterfaceArray); index++) {
            this.list.add(partInterfaceArray[JR_index((void *)(partInterfaceArray), index)]);
        } }
        jtemp2 = CountedPickedUpLayerInterfaceFactoryPool_getInstance();
        countedBasicArrayList = jtemp2.getList();
        layerInterfaceFactoryInterface = null;
        size = countedBasicArrayList.size();
        { int index; for (index = 0; index < size; index++) {
            layerInterfaceFactoryInterface = ((CountedPickedUpLayerInterfaceFactory)(countedBasicArrayList.objectArray[JR_index((void *)(countedBasicArrayList.objectArray), index)]));
            this.list.add((CountedLayerInterfaceFactoryPart { }).jinit_CountedLayerInterfaceFactoryPart_2(0, layerInterfaceFactoryInterface));
        } }
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(JR_lit("Total Parts: "));
        stringBuffer.appendint(this.list.size());
        stringBuffer.append(JR_lit(" Counted: "));
        stringBuffer.appendint(countedBasicArrayList.size());
        commonStrings = CommonStrings_getInstance();
        this.logUtil.putF(stringBuffer.toString(), this, commonStrings.GET_INSTANCE);
        newPartInterfaceArray = ((JObject *) JR_newArray(sizeof(JObject), this.list.size()));
        newSize = JR_len(newPartInterfaceArray);
        { int index; for (index = 0; index < newSize; index++) {
            newPartInterfaceArray[JR_index((void *)(newPartInterfaceArray), index)] = ((JObject)(this.list.get_(index)));
        } }
        return newPartInterfaceArray;
   }
};

MakeCountedPartsSingletonArrayFactory MakeCountedPartsSingletonArrayFactory_instance;

void MakeCountedPartsSingletonArrayFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   MakeCountedPartsSingletonArrayFactory_instance = (MakeCountedPartsSingletonArrayFactory { }).jinit_MakeCountedPartsSingletonArrayFactory_0();
}

MakeCountedPartsSingletonArrayFactory MakeCountedPartsSingletonArrayFactory_getInstance()
{
        return (MakeCountedPartsSingletonArrayFactory_jclinit(), MakeCountedPartsSingletonArrayFactory_instance);
}


