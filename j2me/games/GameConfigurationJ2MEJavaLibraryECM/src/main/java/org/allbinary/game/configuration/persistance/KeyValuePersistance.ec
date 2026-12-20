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
// package org.allbinary.game.configuration.persistance
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BasicPersitance"
import "TsUtil"
import "AbeClientInformationInterface"
import "NullRecordStore"
import "RecordStore"
import "PreLogUtil"
import "NullRecordFilter"
import "NullRecordComparator"
import "RecordEnumeration"
import "ABHashtable"
import "SmallIntegerSingletonFactory"
import "StringMaker"
import "ByteArrayInputStream"
import "DataInputStream"
import "StringUtil"
import "ByteArrayOutputStream"
import "DataOutputStream"
import "CommonSeps"
import "HashtableUtil"

public class KeyValuePersistance : BasicPersitance
{
public:
   TsUtil tsUtil;

   void jfields_KeyValuePersistance()
   {
    this.tsUtil = TsUtil_getInstance();
   }
   KeyValuePersistance jinit_KeyValuePersistance_1(JString recordId)
   {
      {
        jinit_BasicPersitance_1(recordId);
        jfields_KeyValuePersistance();
      }
      return this;
   }
   virtual void loadAll(JObject abeClientInformation)
   {
        this.loadAllSize(abeClientInformation, 1);
   }
   virtual void loadAllSize(JObject abeClientInformation, int size)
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
            ABHashtable hashtable;
            JString name;
            JString value;
            SmallIntegerSingletonFactory smallIntegerSingletonFactory;
            StringMaker stringBuffer;
            char * recordAsBytes;
            ByteArrayInputStream byteArrayInputStream;
            DataInputStream inputStream;
            recordStore = RecordStore_openRecordStore_2_Stringboolean(this.getRecordId(abeClientInformation), true);
            recordEnum = recordStore.enumerateRecords_3_RecordFilterRecordComparatorboolean((NullRecordFilter_jclinit(), NullRecordFilter_NULL_RECORD_FILTER), (NullRecordComparator_jclinit(), NullRecordComparator_NULL_RECORD_COMPARATOR), true);
            hashtable = null;
            name = null;
            value = null;
            smallIntegerSingletonFactory = SmallIntegerSingletonFactory_getInstance();
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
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
                    byteArrayInputStream = (ByteArrayInputStream { }).jinit_ByteArrayInputStream_1((void *)(recordAsBytes));
                    inputStream = (DataInputStream { }).jinit_DataInputStream_1(byteArrayInputStream);
                    hashtable = (ABHashtable { }).jinit_ABHashtable_0();
                    { int index; for (index = 0; index < size; index++) {
                        name = inputStream.readUTF();
                        inputStream.readUTF();
                        value = inputStream.readUTF();
                        hashtable.put(name, value);
                    } }
                    this.valueList.add(hashtable);
                    this.idList.add(smallIntegerSingletonFactory.getAt(id));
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
      StringMaker jtemp5;
      StringUtil jtemp6;
      HashtableUtil jtemp7;
        RecordStore recordStore;
        recordStore = (NullRecordStore_jclinit(), NullRecordStore_NULL_RECORD_STORE);
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            ByteArrayOutputStream byteArrayOutputStream;
            DataOutputStream outputStream;
            JString value;
            CommonSeps commonSeps;
            JObject * objectArray;
            JObject anyType;
            int size;
            TsUtil tsUtil;
            char * savedGameBytes;
            jtemp6 = StringUtil_getInstance();
            jtemp5 = (StringMaker { }).jinit_StringMaker_0();
            jtemp4 = jtemp5.append(this.persistanceStrings.SAVING);
            jtemp3 = jtemp4.append(jtemp6.toString1(hashtable));
            this.logUtil.putF(jtemp3.toString(), this, this.commonStrings.SAVE);
            recordStore = RecordStore_openRecordStore_2_Stringboolean(this.getRecordId(abeClientInformation), true);
            byteArrayOutputStream = (ByteArrayOutputStream { }).jinit_ByteArrayOutputStream_0();
            outputStream = (DataOutputStream { }).jinit_DataOutputStream_1(byteArrayOutputStream);
            value = null;
            commonSeps = CommonSeps_getInstance();
            jtemp7 = HashtableUtil_getInstance();
            objectArray = (void *)(jtemp7.getKeysAsArray(hashtable));
            anyType = null;
            size = JR_len(objectArray);
            { int index; for (index = 0; index < size; index++) {
                outputStream.writeUTF(((JString)(objectArray[JR_index((void *)(objectArray), index)])));
                outputStream.writeUTF(commonSeps.EQUALS);
                anyType = ((JObject)(objectArray[JR_index((void *)(objectArray), index)]));
                value = ((JString)(hashtable.get_(anyType)));
                outputStream.writeUTF(value);
            } }
            tsUtil = TsUtil_getInstance();
            savedGameBytes = (void *)(tsUtil.getByteArray(byteArrayOutputStream.toString()));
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
   virtual ABHashtable get_(int index)
   {
        ABHashtable hashtable;
        hashtable = ((ABHashtable)(this.valueList.objectArray[JR_index((void *)(this.valueList.objectArray), index)]));
        return hashtable;
   }
};


void KeyValuePersistance_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


