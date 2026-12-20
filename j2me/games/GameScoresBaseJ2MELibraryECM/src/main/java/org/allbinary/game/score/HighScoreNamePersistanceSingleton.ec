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
// package org.allbinary.game.score
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "TsUtil"
import "CommonStrings"
import "PlatformRecordIdUtil"
import "StringUtil"
import "BasicArrayListD"
import "BasicArrayList"
import "AbeClientInformationInterface"
import "GameInfo"
import "NullRecordStore"
import "RecordStore"
import "PreLogUtil"
import "StringMaker"
import "RecordStoreException"
import "NullRecordFilter"
import "NullRecordComparator"
import "RecordEnumeration"
import "SmallIntegerSingletonFactory"
import "ByteArrayInputStream"
import "DataInputStream"
import "ExceptionUtil"
import "ByteArrayOutputStream"
import "DataOutputStream"

public class HighScoreNamePersistanceSingleton : JObject
{
public:
   LogUtil logUtil;
   TsUtil tsUtil;
   CommonStrings commonStrings;
   PlatformRecordIdUtil platformRecordIdUtil;
   JString RECORD_ID;
   JString name;
   BasicArrayList nameBasicArrayList;

   void jfields_HighScoreNamePersistanceSingleton()
   {
      StringUtil jtemp1;
    this.logUtil = LogUtil_getInstance();
    this.tsUtil = TsUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    this.platformRecordIdUtil = PlatformRecordIdUtil_getInstance();
    this.RECORD_ID = JR_lit("_SN");
    jtemp1 = StringUtil_getInstance();
    this.name = jtemp1.EMPTY_STRING;
    this.nameBasicArrayList = (BasicArrayListD { }).jinit_BasicArrayListD_0();
   }

   HighScoreNamePersistanceSingleton jinit_HighScoreNamePersistanceSingleton_0()
   {
      jinit_JObject_0();
      jfields_HighScoreNamePersistanceSingleton();
      return this;
   }
   virtual void clear()
   {
      StringUtil jtemp2;
        jtemp2 = StringUtil_getInstance();
        this.name = jtemp2.EMPTY_STRING;
   }
   virtual void deleteAll(JObject abeClientInformation, GameInfo gameInfo)
   {
        int size;
        size = this.nameBasicArrayList.size();
        { int index; for (index = 0; index < size; index++) {
            Integer integer;
            integer = ((Integer)(this.nameBasicArrayList.objectArray[JR_index((void *)(this.nameBasicArrayList.objectArray), index)]));
            this.delete_(abeClientInformation, gameInfo, integer.intValue());
        } }
        this.clear();
   }
   JString getRecordId(JObject abeClientInformation)
   {
        return this.platformRecordIdUtil.getRecordId(abeClientInformation, this.RECORD_ID);
   }
   virtual void delete_(JObject abeClientInformation, GameInfo gameInfo, int deleteId)
   {
      StringMaker jtemp3;
      StringMaker jtemp4;
      StringMaker jtemp5;
        RecordStore recordStore;
        recordStore = (NullRecordStore_jclinit(), NullRecordStore_NULL_RECORD_STORE);
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            jtemp5 = (StringMaker { }).jinit_StringMaker_0();
            jtemp4 = jtemp5.append(JR_lit("Deleting: "));
            jtemp3 = jtemp4.appendint(deleteId);
            this.logUtil.putF(jtemp3.toString(), this, this.commonStrings.delete_);
            recordStore = RecordStore_openRecordStore_2_Stringboolean(this.getRecordId(abeClientInformation), true);
            recordStore.deleteRecord_1_int(deleteId);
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
                PreLogUtil_put(JR_lit("Closing RecordStore"), this, this.commonStrings.delete_);
                recordStore.closeRecordStore_0();
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual BasicArrayList getIds()
   {
        return this.nameBasicArrayList;
   }
   virtual JString load(JObject abeClientInformation, GameInfo gameInfo)
   {
      StringUtil jtemp6;
      StringMaker jtemp7;
      StringMaker jtemp8;
      StringMaker jtemp9;
      StringMaker jtemp10;
      StringMaker jtemp11;
      StringMaker jtemp12;
      ExceptionUtil jtemp13;
        RecordStore recordStore;
        recordStore = (NullRecordStore_jclinit(), NullRecordStore_NULL_RECORD_STORE);
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            jtemp6 = StringUtil_getInstance();
            if (this.name == jtemp6.EMPTY_STRING) {
                JString LOADING_ID;
                JObject recordEnum;
                SmallIntegerSingletonFactory smallIntegerSingletonFactory;
                char * recordAsBytes;
                ByteArrayInputStream byteArrayInputStream;
                DataInputStream inputStream;
                LOADING_ID = JR_lit("Loading id: ");
                recordStore = RecordStore_openRecordStore_2_Stringboolean(this.getRecordId(abeClientInformation), true);
                recordEnum = recordStore.enumerateRecords_3_RecordFilterRecordComparatorboolean((NullRecordFilter_jclinit(), NullRecordFilter_NULL_RECORD_FILTER), (NullRecordComparator_jclinit(), NullRecordComparator_NULL_RECORD_COMPARATOR), true);
                smallIntegerSingletonFactory = SmallIntegerSingletonFactory_getInstance();
                recordAsBytes = null;
                byteArrayInputStream = null;
                inputStream = null;
                while (((bool (*)(void *))JR_method(recordEnum, "hasNextElement_0"))(recordEnum)) {
                    int id;
                    id = ((int (*)(void *))JR_method(recordEnum, "nextRecordId_0"))(recordEnum);
                    jtemp9 = (StringMaker { }).jinit_StringMaker_0();
                    jtemp8 = jtemp9.append(LOADING_ID);
                    jtemp7 = jtemp8.appendint(id);
                    this.logUtil.putF(jtemp7.toString(), this, this.commonStrings.LOAD);
                    recordAsBytes = (void *)(this.tsUtil.getRecord(recordStore, id));
                    byteArrayInputStream = (ByteArrayInputStream { }).jinit_ByteArrayInputStream_1((void *)(recordAsBytes));
                    inputStream = (DataInputStream { }).jinit_DataInputStream_1(byteArrayInputStream);
                    while (inputStream.available() > 0) {
                        this.name = inputStream.readUTF();
                    }
                    this.nameBasicArrayList.add(smallIntegerSingletonFactory.getAt(id));
                }
            }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            this.save(abeClientInformation, gameInfo, this.name);
            jtemp13 = ExceptionUtil_getInstance();
            jtemp12 = (StringMaker { }).jinit_StringMaker_0();
            jtemp11 = jtemp12.append(this.commonStrings.EXCEPTION_LABEL);
            jtemp10 = jtemp11.append(jtemp13.getStackTrace(e));
            this.logUtil.putF(jtemp10.toString(), this, this.commonStrings.LOAD);
            }
            else jrethrow2 = jcaught2;
            }
            {
                JR_Frame jtry3;
                Throwable jrethrow3 = null;
                JR_push(&jtry3);
                if (setjmp(jtry3.buf) == 0) {
                if (recordStore != null) {
                    PreLogUtil_put(JR_lit("Closing RecordStore"), this, this.commonStrings.LOAD);
                    recordStore.closeRecordStore_0();
                }
                JR_pop(&jtry3);
                } else {
                Throwable jcaught3 = jtry3.exception;
                if (JR_isA(jcaught3, class(RecordStoreException))) {
                RecordStoreException e = (RecordStoreException)jcaught3;
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.LOAD, e);
                }
                else jrethrow3 = jcaught3;
                }
                if (jrethrow3 != null) JR_throw(jrethrow3);
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
        return this.name;
   }
   virtual void save(JObject abeClientInformation, GameInfo gameInfo, JString name)
   {
      StringMaker jtemp14;
      StringMaker jtemp15;
      StringMaker jtemp16;
        RecordStore recordStore;
        recordStore = (NullRecordStore_jclinit(), NullRecordStore_NULL_RECORD_STORE);
        {
            JR_Frame jtry4;
            Throwable jrethrow4 = null;
            JR_push(&jtry4);
            if (setjmp(jtry4.buf) == 0) {
            ByteArrayOutputStream byteArrayOutputStream;
            DataOutputStream outputStream;
            char * savedGameBytes;
            jtemp16 = (StringMaker { }).jinit_StringMaker_0();
            jtemp15 = jtemp16.append(JR_lit("Saving: "));
            jtemp14 = jtemp15.append(name);
            this.logUtil.putF(jtemp14.toString(), this, this.commonStrings.SAVE);
            recordStore = RecordStore_openRecordStore_2_Stringboolean(this.getRecordId(abeClientInformation), true);
            byteArrayOutputStream = (ByteArrayOutputStream { }).jinit_ByteArrayOutputStream_0();
            outputStream = (DataOutputStream { }).jinit_DataOutputStream_1(byteArrayOutputStream);
            outputStream.writeUTF(name);
            savedGameBytes = (void *)(byteArrayOutputStream.toByteArray());
            recordStore.addRecord_3_byteAintint((void *)(savedGameBytes), 0, JR_len(savedGameBytes));
            this.name = name;
            JR_pop(&jtry4);
            } else {
            Throwable jcaught4 = jtry4.exception;
            if (JR_isA(jcaught4, class(Exception))) {
            Exception e = (Exception)jcaught4;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.SAVE, e);
            }
            else jrethrow4 = jcaught4;
            }
            {
                JR_Frame jtry5;
                Throwable jrethrow5 = null;
                JR_push(&jtry5);
                if (setjmp(jtry5.buf) == 0) {
                if (recordStore != null) {
                    PreLogUtil_put(JR_lit("Closing RecordStore"), this, this.commonStrings.SAVE);
                    recordStore.closeRecordStore_0();
                }
                JR_pop(&jtry5);
                } else {
                Throwable jcaught5 = jtry5.exception;
                if (JR_isA(jcaught5, class(RecordStoreException))) {
                RecordStoreException e = (RecordStoreException)jcaught5;
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.SAVE, e);
                }
                else jrethrow5 = jcaught5;
                }
                if (jrethrow5 != null) JR_throw(jrethrow5);
            }
            if (jrethrow4 != null) JR_throw(jrethrow4);
        }
   }
};

HighScoreNamePersistanceSingleton HighScoreNamePersistanceSingleton_SINGLETON;

void HighScoreNamePersistanceSingleton_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   HighScoreNamePersistanceSingleton_SINGLETON = (HighScoreNamePersistanceSingleton { }).jinit_HighScoreNamePersistanceSingleton_0();
}

HighScoreNamePersistanceSingleton HighScoreNamePersistanceSingleton_getInstance()
{
        return (HighScoreNamePersistanceSingleton_jclinit(), HighScoreNamePersistanceSingleton_SINGLETON);
}


