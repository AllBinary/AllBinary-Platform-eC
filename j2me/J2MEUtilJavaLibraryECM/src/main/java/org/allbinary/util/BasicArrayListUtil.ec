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
// package org.allbinary.util
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BasicArrayList"
import "MyRandomFactory"
import "ImmutableBasicArrayList"
import "StringMaker"
import "CommonLabels"
import "CommonPhoneStrings"
import "BasicArrayListD"

public class BasicArrayListUtil : JObject
{
public:
   BasicArrayList * * NULL_ARRAY_OF_ARRAY;
   MyRandomFactory myRandomFactory;
   BasicArrayList immutableInstance;

   void jfields_BasicArrayListUtil()
   {
    this.NULL_ARRAY_OF_ARRAY = ((BasicArrayList * *) JR_newArray2(sizeof(BasicArrayList), 2, 0, 0));
    this.myRandomFactory = MyRandomFactory_getInstance();
    this.immutableInstance = (ImmutableBasicArrayList { }).jinit_ImmutableBasicArrayList_2(JR_lit("Immutable"), 0);
   }

   BasicArrayListUtil jinit_BasicArrayListUtil_0()
   {
      jinit_JObject_0();
      jfields_BasicArrayListUtil();
      return this;
   }
   virtual JObject getRandom(BasicArrayList list)
   {
        int i_random;
        i_random = this.getRandomIndex(list);
        return list.objectArray[JR_index((void *)(list.objectArray), i_random)];
   }
   virtual int getRandomIndex(BasicArrayList list)
   {
        return this.myRandomFactory.getAbsoluteNextInt(list.size());
   }
   virtual void reverse(BasicArrayList list)
   {
        int lastMinusOneIndex;
        JObject temp;
        int size;
        int secondSwapIndex;
        lastMinusOneIndex = list.size() - 2;
        temp = null;
        size = lastMinusOneIndex / 2;
        secondSwapIndex = 0;
        { int index; for (index = 0; index <= size; index++) {
            secondSwapIndex = lastMinusOneIndex - index;
            temp = list.removeAt(index);
            list.addAt(index, list.removeAt(secondSwapIndex));
            list.addAt(secondSwapIndex + 1, temp);
        } }
   }
   virtual JString log(BasicArrayList list)
   {
      CommonLabels jtemp1;
        JString S_LABEL;
        int size;
        StringMaker stringBuffer;
        S_LABEL = JR_lit(" s: ");
        size = list.size();
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        jtemp1 = CommonLabels_getInstance();
        stringBuffer.append(jtemp1.TOTAL_LABEL);
        stringBuffer.appendint(size);
        { int index; for (index = size - 1; index >= 0; index--) {
            BasicArrayList usedList;
            usedList = ((BasicArrayList)(list.objectArray[JR_index((void *)(list.objectArray), index)]));
            stringBuffer.append(S_LABEL);
            stringBuffer.appendint(usedList.size());
        } }
        return stringBuffer.toString();
   }
   virtual BasicArrayList getImmutableInstance()
   {
        return this.immutableInstance;
   }
};

BasicArrayListUtil BasicArrayListUtil_instance;

void BasicArrayListUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   BasicArrayListUtil_instance = (BasicArrayListUtil { }).jinit_BasicArrayListUtil_0();
}

BasicArrayListUtil BasicArrayListUtil_getInstance()
{
        return (BasicArrayListUtil_jclinit(), BasicArrayListUtil_instance);
}

void BasicArrayListUtil_main_(JString * args)
{
      BasicArrayListUtil jtemp2;
        CommonPhoneStrings commonPhoneStrings;
        BasicArrayList list;
        commonPhoneStrings = CommonPhoneStrings_getInstance();
        list = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        list.add(commonPhoneStrings.ONE);
        list.add(commonPhoneStrings.TWO);
        list.add(commonPhoneStrings.THREE);
        list.add(commonPhoneStrings.FOUR);
        list.add(commonPhoneStrings.FIVE);
        list.add(commonPhoneStrings.SIX);
        list.add(commonPhoneStrings.SEVEN);
        list.add(commonPhoneStrings.EIGHT);
        list.add(commonPhoneStrings.NINE);
        jtemp2 = BasicArrayListUtil_getInstance();
        jtemp2.reverse(list);
        JR_println(JR_ofString(list.toString()));
}


