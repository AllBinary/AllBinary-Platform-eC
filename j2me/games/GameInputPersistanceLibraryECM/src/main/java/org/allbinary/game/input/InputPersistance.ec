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
import "TsUtil"
import "HashtableUtil"
import "NullRecordStore"
import "RecordStore"
import "PreLogUtil"
import "NullRecordFilter"
import "NullRecordComparator"
import "RecordEnumeration"
import "Input"
import "ABHashtable"
import "GameKeyMappingFactory"
import "StringMaker"
import "InputFactory"
import "SmallIntegerSingletonFactory"
import "StdUtil"
import "ByteArrayInputStream"
import "DataInputStream"
import "AbeClientInformationInterface"
import "StringUtil"
import "ByteArrayOutputStream"
import "DataOutputStream"
import "BasicArrayList"
import "CommonSeps"

//GameInputPersistanceLibrary
public class InputPersistance : BasicPersitance
{
public:
   TsUtil tsUtil;
   HashtableUtil hashtableUtil;

   void jfields_InputPersistance()
   {
    this.tsUtil = TsUtil_getInstance();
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
        RecordStore recordStore;
        recordStore = (NullRecordStore_jclinit(), NullRecordStore_NULL_RECORD_STORE);
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            JObject recordEnum;
            int64 gameActionInputId;
            int64 inputId;
            Input gameActionInput;
            Input input;
            ABHashtable hashtable;
            GameKeyMappingFactory gameKeyFactory;
            StringMaker stringBuffer;
            InputFactory inputFactory;
            SmallIntegerSingletonFactory smallIntegerSingletonFactory;
            StdUtil stdUtil;
            char * recordAsBytes;
            ByteArrayInputStream byteArrayInputStream;
            DataInputStream inputStream;
            recordStore = RecordStore_openRecordStore_2_Stringboolean(this.getRecordId(abeClientInformation), true);
            recordEnum = recordStore.enumerateRecords_3_RecordFilterRecordComparatorboolean((NullRecordFilter_jclinit(), NullRecordFilter_NULL_RECORD_FILTER), (NullRecordComparator_jclinit(), NullRecordComparator_NULL_RECORD_COMPARATOR), true);
            gameActionInputId = 0;
            inputId = 0;
            gameActionInput = null;
            input = null;
            hashtable = null;
            gameKeyFactory = GameKeyMappingFactory_getInstance();
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            inputFactory = InputFactory_getInstance();
            smallIntegerSingletonFactory = SmallIntegerSingletonFactory_getInstance();
            stdUtil = StdUtil_getInstance();
            recordAsBytes = null;
            byteArrayInputStream = null;
            inputStream = null;
            while (((bool (*)(void *))JR_method(recordEnum, "hasNextElement_0"))(recordEnum)) {
                int id;
                id = ((int (*)(void *))JR_method(recordEnum, "nextRecordId_0"))(recordEnum);
                stringBuffer.delete_(0, stringBuffer.length());
                jtemp2 = stringBuffer.append(this.persistanceStrings.LOADING_ID);
                jtemp1 = jtemp2.appendint(id);
                this.logUtil.putF(jtemp1.toString(), this, this.persistanceStrings.LOAD_ALL);
                recordAsBytes = (void *)(this.tsUtil.getRecord(recordStore, id));
                if (recordAsBytes != null) {
                    int value;
                    byteArrayInputStream = (ByteArrayInputStream { }).jinit_ByteArrayInputStream_1((void *)(recordAsBytes));
                    inputStream = (DataInputStream { }).jinit_DataInputStream_1(byteArrayInputStream);
                    hashtable = stdUtil.createHashtable();
                    value = 0;
                    while (inputStream.available() > 0) {
                        JString gameActionInputIdAsString;
                        gameActionInputIdAsString = inputStream.readUTF();
                        value = Integer_parseInt(gameActionInputIdAsString);
                        gameActionInputId = ((int64) value);
                        inputStream.readUTF();
                        value = Integer_parseInt(inputStream.readUTF());
                        inputId = ((int64) value);
                        gameActionInput = gameKeyFactory.getGameKey(((int) gameActionInputId));
                        input = inputFactory.getInstanceById(((int) inputId));
                        if (input == inputFactory.NO_INPUT || gameActionInput == null) {
                            stringBuffer.delete_(0, stringBuffer.length());
                            if (input == inputFactory.NO_INPUT) {
                                stringBuffer.append(this.persistanceStrings.ERROR_LOADING_ID);
                                stringBuffer.appendlong(inputId);
                                stringBuffer.append(this.persistanceStrings.GAME_ACTION_INPUT);
                                stringBuffer.appendlong(gameActionInputId);
                                PreLogUtil_put(stringBuffer.toString(), this, this.persistanceStrings.LOAD_ALL);
                            }
                            if (gameActionInput == null) {
                                stringBuffer.delete_(0, stringBuffer.length());
                                stringBuffer.append(this.persistanceStrings.ERROR_LOADING);
                                stringBuffer.appendlong(gameActionInputId);
                                stringBuffer.append(this.persistanceStrings.ID);
                                stringBuffer.appendlong(inputId);
                                PreLogUtil_put(stringBuffer.toString(), this, this.persistanceStrings.LOAD_ALL);
                            }
                        } else {
                        }
                        hashtable.put(input, gameActionInput);
                    }
                    this.valueList.add(hashtable);
                    this.idList.add(smallIntegerSingletonFactory.getAt(id));
                } else {
                }
            }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            JR_throw(e);
            }
            else jrethrow1 = jcaught1;
            }
            if (recordStore != null) {
                PreLogUtil_put(this.persistanceStrings.CLOSING_RECORDSTORE, this, this.persistanceStrings.LOAD_ALL);
                recordStore.closeRecordStore_0();
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual void save(JObject abeClientInformation, ABHashtable hashtable)
   {
      StringMaker jtemp3;
      StringMaker jtemp4;
      StringUtil jtemp5;
      Integer jtemp6;
      Integer jtemp7;
        RecordStore recordStore;
        recordStore = (NullRecordStore_jclinit(), NullRecordStore_NULL_RECORD_STORE);
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            StringMaker stringBuffer;
            ByteArrayOutputStream byteArrayOutputStream;
            DataOutputStream outputStream;
            Input gameActionInput;
            BasicArrayList list;
            Input input;
            char * savedGameBytes;
            CommonSeps commonSeps;
            SmallIntegerSingletonFactory smallIntegerSingletonFactory;
            JObject * inputObjectArray;
            int size;
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            jtemp5 = StringUtil_getInstance();
            jtemp4 = stringBuffer.append(this.persistanceStrings.SAVING);
            jtemp3 = jtemp4.append(jtemp5.toString1(hashtable));
            PreLogUtil_put(jtemp3.toString(), this, this.commonStrings.SAVE);
            recordStore = RecordStore_openRecordStore_2_Stringboolean(this.getRecordId(abeClientInformation), true);
            byteArrayOutputStream = (ByteArrayOutputStream { }).jinit_ByteArrayOutputStream_0();
            outputStream = (DataOutputStream { }).jinit_DataOutputStream_1(byteArrayOutputStream);
            gameActionInput = null;
            list = null;
            input = null;
            savedGameBytes = null;
            commonSeps = CommonSeps_getInstance();
            smallIntegerSingletonFactory = SmallIntegerSingletonFactory_getInstance();
            inputObjectArray = (void *)(this.hashtableUtil.getKeysAsArray(hashtable));
            size = JR_len(inputObjectArray);
            { int index; for (index = 0; index < size; index++) {
                gameActionInput = ((Input)(inputObjectArray[JR_index((void *)(inputObjectArray), index)]));
                list = ((BasicArrayList)(hashtable.get_(((JObject)(inputObjectArray[JR_index((void *)(inputObjectArray), index)])))));
                { int index2; for (index2 = 0; index2 < list.size(); index2++) {
                    JString gameActionInputIdAsString;
                    JString inputIdAsString;
                    jtemp6 = smallIntegerSingletonFactory.getAt(gameActionInput.getId());
                    gameActionInputIdAsString = jtemp6.toString();
                    outputStream.writeUTF(gameActionInputIdAsString);
                    outputStream.writeUTF(commonSeps.EQUALS);
                    input = ((Input)(list.objectArray[JR_index((void *)(list.objectArray), index2)]));
                    jtemp7 = smallIntegerSingletonFactory.getAt(input.getId());
                    inputIdAsString = jtemp7.toString();
                    outputStream.writeUTF(inputIdAsString);
                } }
            } }
            savedGameBytes = (void *)(byteArrayOutputStream.toByteArray());
            recordStore.addRecord_3_byteAintint((void *)(savedGameBytes), 0, JR_len(savedGameBytes));
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            JR_throw(e);
            }
            else jrethrow2 = jcaught2;
            }
            if (recordStore != null) {
                PreLogUtil_put(this.persistanceStrings.CLOSING_RECORDSTORE, this, this.commonStrings.SAVE);
                recordStore.closeRecordStore_0();
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
};


void InputPersistance_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


