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
// package org.allbinary.game.input
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BasicPersitance"
import "HashtableUtil"
import "RecordStore"
import "NullRecordFilter"
import "NullRecordComparator"
import "RecordEnumeration"
import "ABHashtable"
import "StringMaker"
import "SmallIntegerSingletonFactory"
import "StdUtil"
import "AbeClientInformationInterface"
import "PreLogUtil"
import "StringUtil"
import "Input"
import "BasicArrayList"

//GameInputNoPersistanceLibrary
public class InputPersistance : BasicPersitance
{
public:
   HashtableUtil hashtableUtil;

   void jfields_InputPersistance()
   {
    this.hashtableUtil = HashtableUtil_getInstance();
   }
   InputPersistance jinit_InputPersistance_1(JString name)
   {
      {
        jinit_BasicPersitance_1(name);
        jfields_InputPersistance();
      }
      return this;
   }
   virtual void loadAll(JObject abeClientInformation)
   {
      StringMaker jtemp1;
      StringMaker jtemp2;
      StdUtil jtemp3;
        RecordStore recordStore;
        JObject recordEnum;
        ABHashtable hashtable;
        StringMaker stringBuffer;
        SmallIntegerSingletonFactory smallIntegerSingletonFactory;
        int id;
        recordStore = RecordStore_openRecordStore_2_Stringboolean(this.getRecordId(abeClientInformation), true);
        recordEnum = recordStore.enumerateRecords_3_RecordFilterRecordComparatorboolean((NullRecordFilter_jclinit(), NullRecordFilter_NULL_RECORD_FILTER), (NullRecordComparator_jclinit(), NullRecordComparator_NULL_RECORD_COMPARATOR), true);
        hashtable = null;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        smallIntegerSingletonFactory = SmallIntegerSingletonFactory_getInstance();
        id = 0;
        while (((bool (*)(void *))JR_method(recordEnum, "hasNextElement_0"))(recordEnum)) {
            id = ((int (*)(void *))JR_method(recordEnum, "nextRecordId_0"))(recordEnum);
            stringBuffer.delete_(0, stringBuffer.length());
            jtemp2 = stringBuffer.append(this.persistanceStrings.LOADING_ID);
            jtemp1 = jtemp2.appendint(id);
            this.logUtil.putF(jtemp1.toString(), this, this.persistanceStrings.LOAD_ALL);
            jtemp3 = StdUtil_getInstance();
            hashtable = jtemp3.createHashtable();
            this.valueList.add(hashtable);
            this.idList.add(smallIntegerSingletonFactory.getAt(id));
        }
        recordStore.closeRecordStore_0();
   }
   virtual void save(JObject abeClientInformation, ABHashtable hashtable)
   {
      StringMaker jtemp4;
      StringMaker jtemp5;
      StringMaker jtemp6;
      StringUtil jtemp7;
        RecordStore recordStore;
        Input gameActionInput;
        BasicArrayList list;
        Input input;
        JObject * inputObjectArray;
        int size;
        jtemp7 = StringUtil_getInstance();
        jtemp6 = (StringMaker { }).jinit_StringMaker_0();
        jtemp5 = jtemp6.append(this.persistanceStrings.NOT_SAVING);
        jtemp4 = jtemp5.append(jtemp7.toString1(hashtable));
        PreLogUtil_put(jtemp4.toString(), this, this.commonStrings.SAVE);
        recordStore = RecordStore_openRecordStore_2_Stringboolean(this.getRecordId(abeClientInformation), true);
        gameActionInput = null;
        list = null;
        input = null;
        inputObjectArray = (void *)(this.hashtableUtil.getKeysAsArray(hashtable));
        size = JR_len(inputObjectArray);
        { int index; for (index = 0; index < size; index++) {
            gameActionInput = ((Input)(inputObjectArray[JR_index((void *)(inputObjectArray), index)]));
            list = ((BasicArrayList)(hashtable.get_(inputObjectArray[JR_index((void *)(inputObjectArray), index)])));
            { int index2; for (index2 = 0; index2 < list.size(); index2++) {
                input = ((Input)(list.get_(index2)));
            } }
        } }
        recordStore.closeRecordStore_0();
   }
};


void InputPersistance_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


