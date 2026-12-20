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
import "HighScores"
import "StdUtil"
import "ABHashtable"
import "LogUtil"
import "CommonStrings"
import "PlatformRecordIdUtil"
import "TsUtil"
import "GameInfo"
import "AbeClientInformationInterface"
import "RecordComparator"
import "StringMaker"
import "CommonSeps"
import "NullRecordStore"
import "RecordStore"
import "PreLogUtil"
import "RecordStoreException"
import "IOException"
import "HighScore"
import "NullRecordFilter"
import "NullRecordComparator"
import "RecordEnumeration"
import "ScoreComparator"
import "ByteArrayInputStream"
import "DataInputStream"
import "BasicArrayListD"
import "BasicArrayList"
import "EOFException"
import "RecordStoreNotFoundException"

public class RecordStoreHighScores : HighScores
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   PlatformRecordIdUtil platformRecordIdUtil;
   TsUtil tsUtil;
   JString RECORD_ID;
   int MAXHIGHSCORES;
   GameInfo gameInfo;
   JObject abeClientInformation;
   JObject recordComparatorInterface;

   void jfields_RecordStoreHighScores()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    this.platformRecordIdUtil = PlatformRecordIdUtil_getInstance();
    this.tsUtil = TsUtil_getInstance();
    this.RECORD_ID = JR_lit("_HS");
    this.MAXHIGHSCORES = 100;
   }
   RecordStoreHighScores jinit_RecordStoreHighScores_6(JObject abeClientInformation, GameInfo gameInfo, JString name, JString heading, JString columnTwoHeading, JObject recordComparatorInterface)
   {
      {
        jinit_HighScores_3(name, heading, columnTwoHeading);
        jfields_RecordStoreHighScores();
        this.abeClientInformation = abeClientInformation;
        this.gameInfo = gameInfo;
        this.recordComparatorInterface = recordComparatorInterface;
        this.load();
      }
      return this;
   }
   JString getRecordId(JObject abeClientInformation)
   {
      StringMaker jtemp2;
      StringMaker jtemp3;
      StringMaker jtemp4;
      StringMaker jtemp5;
      CommonSeps jtemp6;
        jtemp6 = CommonSeps_getInstance();
        jtemp5 = (StringMaker { }).jinit_StringMaker_0();
        jtemp4 = jtemp5.append(jtemp6.UNDERSCORE);
        jtemp3 = jtemp4.append(this.getName());
        jtemp2 = jtemp3.append(this.RECORD_ID);
        return this.platformRecordIdUtil.getRecordId(abeClientInformation, jtemp2.toString());
   }
   virtual void addHighScore(HighScore newHighScore)
   {
      StringMaker jtemp7;
      StringMaker jtemp8;
      StringMaker jtemp9;
        RecordStore recordStore;
        recordStore = (NullRecordStore_jclinit(), NullRecordStore_NULL_RECORD_STORE);
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            char * highScoreBytes;
            int recordId;
            jtemp9 = (StringMaker { }).jinit_StringMaker_0();
            jtemp8 = jtemp9.append(JR_lit("Adding HighScore: "));
            jtemp7 = jtemp8.appendlong(newHighScore.getScore());
            this.logUtil.putF(jtemp7.toString(), this, this.commonStrings.ADD);
            if (this.isTooManyHighScores()) {
                this.logUtil.putF(JR_lit("Removing Lowest Score"), this, this.commonStrings.ADD);
                this.removeLowestHighScore();
            }
            recordStore = RecordStore_openRecordStore_2_Stringboolean(this.getRecordId(this.abeClientInformation), true);
            highScoreBytes = (void *)(newHighScore.getAsBytes());
            recordId = recordStore.addRecord_3_byteAintint((void *)(highScoreBytes), 0, JR_len(highScoreBytes));
            this.load();
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(RecordStoreException))) {
            RecordStoreException e = (RecordStoreException)jcaught1;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.ADD, e);
            }
            else if (JR_isA(jcaught1, class(IOException))) {
            IOException e = (IOException)jcaught1;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.ADD, e);
            }
            else if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.ADD, e);
            }
            else jrethrow1 = jcaught1;
            }
            {
                JR_Frame jtry2;
                Throwable jrethrow2 = null;
                JR_push(&jtry2);
                if (setjmp(jtry2.buf) == 0) {
                if (recordStore != null) {
                    PreLogUtil_put(JR_lit("Closing RecordStore"), this, this.commonStrings.ADD);
                    recordStore.closeRecordStore_0();
                }
                JR_pop(&jtry2);
                } else {
                Throwable jcaught2 = jtry2.exception;
                if (JR_isA(jcaught2, class(RecordStoreException))) {
                RecordStoreException e = (RecordStoreException)jcaught2;
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.ADD, e);
                }
                else jrethrow2 = jcaught2;
                }
                if (jrethrow2 != null) JR_throw(jrethrow2);
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   void removeLowestHighScore()
   {
      StringMaker jtemp10;
      StringMaker jtemp11;
      StringMaker jtemp12;
        RecordStore recordStore;
        recordStore = (NullRecordStore_jclinit(), NullRecordStore_NULL_RECORD_STORE);
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
            JObject recordEnum;
            ScoreComparator scoreComparator;
            HighScore bestHighScore;
            char * recordAsBytes;
            ByteArrayInputStream byteArrayInputStream;
            DataInputStream inputStream;
            recordStore = RecordStore_openRecordStore_2_Stringboolean(this.getRecordId(this.abeClientInformation), true);
            recordEnum = recordStore.enumerateRecords_3_RecordFilterRecordComparatorboolean((NullRecordFilter_jclinit(), NullRecordFilter_NULL_RECORD_FILTER), (NullRecordComparator_jclinit(), NullRecordComparator_NULL_RECORD_COMPARATOR), true);
            scoreComparator = (((ScoreComparator)(this.recordComparatorInterface)));
            bestHighScore = (HighScore { }).jinit_HighScore_4(-1, JR_lit("none"), (GameInfo_jclinit(), GameInfo_NONE), scoreComparator.getBestScore());
            recordAsBytes = null;
            byteArrayInputStream = null;
            inputStream = null;
            while (((bool (*)(void *))JR_method(recordEnum, "hasNextElement_0"))(recordEnum)) {
                int id;
                id = ((int (*)(void *))JR_method(recordEnum, "nextRecordId_0"))(recordEnum);
                recordAsBytes = (void *)(this.tsUtil.getRecord(recordStore, id));
                if (recordAsBytes != null) {
                    JString name;
                    int64 nextScore;
                    HighScore nextCurrentHighScore;
                    byteArrayInputStream = (ByteArrayInputStream { }).jinit_ByteArrayInputStream_1((void *)(recordAsBytes));
                    inputStream = (DataInputStream { }).jinit_DataInputStream_1(byteArrayInputStream);
                    name = inputStream.readUTF();
                    nextScore = inputStream.readLong();
                    nextCurrentHighScore = (HighScore { }).jinit_HighScore_4(id, name, (GameInfo_jclinit(), GameInfo_NONE), nextScore);
                    if (((int (*)(void *, void *, void *))JR_method(this.recordComparatorInterface, "compare_2_byteAbyteA"))(this.recordComparatorInterface, (void *)(nextCurrentHighScore.getAsBytes()), (void *)(bestHighScore.getAsBytes())) == (RecordComparator_jclinit(), RecordComparator_FOLLOWS)) {
                        bestHighScore = nextCurrentHighScore;
                    }
                }
            }
            if (bestHighScore.getId() != -1) {
                jtemp12 = (StringMaker { }).jinit_StringMaker_0();
                jtemp11 = jtemp12.append(JR_lit("Removing Lowest HighScore: "));
                jtemp10 = jtemp11.appendlong(bestHighScore.getScore());
                this.logUtil.putF(jtemp10.toString(), this, this.commonStrings.LOAD);
                recordStore.deleteRecord_1_int(bestHighScore.getId());
            }
            JR_pop(&jtry3);
            } else {
            Throwable jcaught3 = jtry3.exception;
            if (JR_isA(jcaught3, class(RecordStoreException))) {
            RecordStoreException e = (RecordStoreException)jcaught3;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("removeLowestHighScore"), e);
            }
            else if (JR_isA(jcaught3, class(Exception))) {
            Exception e = (Exception)jcaught3;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("removeLowestHighScore"), e);
            }
            else jrethrow3 = jcaught3;
            }
            {
                JR_Frame jtry4;
                Throwable jrethrow4 = null;
                JR_push(&jtry4);
                if (setjmp(jtry4.buf) == 0) {
                if (recordStore != null) {
                    PreLogUtil_put(JR_lit("Closing RecordStore"), this, JR_lit("removeLowestHighScore"));
                    recordStore.closeRecordStore_0();
                }
                JR_pop(&jtry4);
                } else {
                Throwable jcaught4 = jtry4.exception;
                if (JR_isA(jcaught4, class(RecordStoreException))) {
                RecordStoreException e = (RecordStoreException)jcaught4;
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("removeLowestHighScore"), e);
                }
                else jrethrow4 = jcaught4;
                }
                if (jrethrow4 != null) JR_throw(jrethrow4);
            }
            if (jrethrow3 != null) JR_throw(jrethrow3);
        }
   }
   void load()
   {
        RecordStore recordStore;
        recordStore = (NullRecordStore_jclinit(), NullRecordStore_NULL_RECORD_STORE);
        {
            JR_Frame jtry5;
            Throwable jrethrow5 = null;
            JR_push(&jtry5);
            if (setjmp(jtry5.buf) == 0) {
            JObject recordEnum;
            char * recordAsBytes;
            ByteArrayInputStream byteArrayInputStream;
            DataInputStream inputStream;
            recordStore = RecordStore_openRecordStore_2_Stringboolean(this.getRecordId(this.abeClientInformation), true);
            this.setList((BasicArrayListD { }).jinit_BasicArrayListD_0());
            recordEnum = recordStore.enumerateRecords_3_RecordFilterRecordComparatorboolean((NullRecordFilter_jclinit(), NullRecordFilter_NULL_RECORD_FILTER), (NullRecordComparator_jclinit(), NullRecordComparator_NULL_RECORD_COMPARATOR), true);
            recordAsBytes = null;
            byteArrayInputStream = null;
            inputStream = null;
            while (((bool (*)(void *))JR_method(recordEnum, "hasNextElement_0"))(recordEnum)) {
                int id;
                id = ((int (*)(void *))JR_method(recordEnum, "nextRecordId_0"))(recordEnum);
                recordAsBytes = (void *)(this.tsUtil.getRecord(recordStore, id));
                if (recordAsBytes != null) {
                    byteArrayInputStream = (ByteArrayInputStream { }).jinit_ByteArrayInputStream_1((void *)(recordAsBytes));
                    inputStream = (DataInputStream { }).jinit_DataInputStream_1(byteArrayInputStream);
                    {
                        JR_Frame jtry7;
                        Throwable jrethrow7 = null;
                        JR_push(&jtry7);
                        if (setjmp(jtry7.buf) == 0) {
                        JString name;
                        int64 score;
                        HighScore newHighScore;
                        BasicArrayList list;
                        int size;
                        int lastIndex;
                        name = inputStream.readUTF();
                        score = inputStream.readLong();
                        newHighScore = (HighScore { }).jinit_HighScore_4(id, name, (GameInfo_jclinit(), GameInfo_NONE), score);
                        list = this.getList();
                        size = list.size();
                        lastIndex = size;
                        { int index; for (index = 0; index < size; index++) {
                            HighScore highScore;
                            highScore = ((HighScore)(list.objectArray[JR_index((void *)(list.objectArray), index)]));
                            if (((int (*)(void *, void *, void *))JR_method(this.recordComparatorInterface, "compare_2_byteAbyteA"))(this.recordComparatorInterface, (void *)(newHighScore.getAsBytes()), (void *)(highScore.getAsBytes())) == (RecordComparator_jclinit(), RecordComparator_PRECEDES)) {
                                lastIndex = index;
                                break;
                            }
                        } }
                        list.addAt(lastIndex, newHighScore);
                        JR_pop(&jtry7);
                        } else {
                        Throwable jcaught7 = jtry7.exception;
                        if (JR_isA(jcaught7, class(EOFException))) {
                        EOFException e = (EOFException)jcaught7;
                        this.logUtil.put(JR_lit("EOF"), this, this.commonStrings.LOAD, e);
                        JR_throw(e);
                        }
                        else jrethrow7 = jcaught7;
                        }
                        if (jrethrow7 != null) JR_throw(jrethrow7);
                    }
                }
            }
            JR_pop(&jtry5);
            } else {
            Throwable jcaught5 = jtry5.exception;
            if (JR_isA(jcaught5, class(RecordStoreNotFoundException))) {
            RecordStoreNotFoundException e = (RecordStoreNotFoundException)jcaught5;
            this.logUtil.put(JR_lit("No High Scores"), this, this.commonStrings.LOAD, e);
            }
            else if (JR_isA(jcaught5, class(RecordStoreException))) {
            RecordStoreException e = (RecordStoreException)jcaught5;
            this.logUtil.put(this.commonStrings.UNKNOWN, this, this.commonStrings.LOAD, e);
            }
            else if (JR_isA(jcaught5, class(IOException))) {
            IOException e = (IOException)jcaught5;
            this.logUtil.put(this.commonStrings.UNKNOWN, this, this.commonStrings.LOAD, e);
            }
            else if (JR_isA(jcaught5, class(Exception))) {
            Exception e = (Exception)jcaught5;
            this.logUtil.put(this.commonStrings.UNKNOWN, this, this.commonStrings.LOAD, e);
            }
            else jrethrow5 = jcaught5;
            }
            {
                JR_Frame jtry6;
                Throwable jrethrow6 = null;
                JR_push(&jtry6);
                if (setjmp(jtry6.buf) == 0) {
                if (recordStore != null) {
                    PreLogUtil_put(JR_lit("Closing RecordStore"), this, this.commonStrings.LOAD);
                    recordStore.closeRecordStore_0();
                }
                JR_pop(&jtry6);
                } else {
                Throwable jcaught6 = jtry6.exception;
                if (JR_isA(jcaught6, class(RecordStoreException))) {
                RecordStoreException e = (RecordStoreException)jcaught6;
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.LOAD, e);
                }
                else jrethrow6 = jcaught6;
                }
                if (jrethrow6 != null) JR_throw(jrethrow6);
            }
            if (jrethrow5 != null) JR_throw(jrethrow5);
        }
   }
   bool isTooManyHighScores()
   {
      BasicArrayList jtemp13;
      StringMaker jtemp14;
      StringMaker jtemp15;
      StringMaker jtemp16;
        jtemp13 = this.getList();
        if (this.getList() != null && jtemp13.size() < this.MAXHIGHSCORES) {
            return false;
        } else {
            jtemp16 = (StringMaker { }).jinit_StringMaker_0();
            jtemp15 = jtemp16.append(JR_lit("HighScores RecordStore Max Reached: "));
            jtemp14 = jtemp15.appendint(this.MAXHIGHSCORES);
            this.logUtil.putF(jtemp14.toString(), this, JR_lit("isTooManyHighScores"));
            return true;
        }
   }
   virtual bool isBestScore(HighScore newHighScore)
   {
        {
            JR_Frame jtry8;
            Throwable jrethrow8 = null;
            JR_push(&jtry8);
            if (setjmp(jtry8.buf) == 0) {
            if (!this.isTooManyHighScores()) {
                this.logUtil.putF(JR_lit("Slot Available for a High Score"), this, JR_lit("isBestScore"));
                { bool jreturnValue = true; JR_pop(&jtry8); return jreturnValue; }
            } else {
                BasicArrayList list;
                int size;
                list = this.getList();
                size = list.size();
                { int index; for (index = 0; index < size; index++) {
                    HighScore highScore;
                    highScore = ((HighScore)(list.objectArray[JR_index((void *)(list.objectArray), index)]));
                    if (((int (*)(void *, void *, void *))JR_method(this.recordComparatorInterface, "compare_2_byteAbyteA"))(this.recordComparatorInterface, (void *)(newHighScore.getAsBytes()), (void *)(highScore.getAsBytes())) == (RecordComparator_jclinit(), RecordComparator_FOLLOWS)) {
                        this.logUtil.putF(JR_lit("Obtained a High Score"), this, JR_lit("isBestScore"));
                        { bool jreturnValue = true; JR_pop(&jtry8); return jreturnValue; }
                    }
                } }
            }
            this.logUtil.putF(JR_lit("Not a High Score"), this, JR_lit("isBestScore"));
            { bool jreturnValue = false; JR_pop(&jtry8); return jreturnValue; }
            JR_pop(&jtry8);
            } else {
            Throwable jcaught8 = jtry8.exception;
            if (JR_isA(jcaught8, class(Exception))) {
            Exception e = (Exception)jcaught8;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.ADD, e);
            JR_throw(e);
            }
            else jrethrow8 = jcaught8;
            }
            if (jrethrow8 != null) JR_throw(jrethrow8);
        }
   }
   virtual JString toString()
   {
      CommonSeps jtemp17;
        StringMaker stringBuffer;
        BasicArrayList list;
        int size;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(HighScores::toString());
        list = this.getList();
        size = list.size();
        { int index; for (index = 0; index < size; index++) {
            HighScore highScore;
            highScore = ((HighScore)(list.objectArray[JR_index((void *)(list.objectArray), index)]));
            stringBuffer.append(highScore.getScoreString());
            jtemp17 = CommonSeps_getInstance();
            stringBuffer.append(jtemp17.COMMA_SEP);
        } }
        return stringBuffer.toString();
   }
};

ABHashtable RecordStoreHighScores_hashTable;

void RecordStoreHighScores_jclinit()
{
   static bool jdone = false;
      StdUtil jtemp1;
   if (jdone) return;
   jdone = true;
   jtemp1 = StdUtil_getInstance();
    
   RecordStoreHighScores_hashTable = jtemp1.createHashtable();
}

// synchronized
HighScores RecordStoreHighScores_getInstance6(JObject abeClientInformation, GameInfo gameInfo, JString highScoreName, JString heading, JString columnTwoHeading, JObject recordComparatorInterface)
{
        JObject highScoresCanBeNull;
        highScoresCanBeNull = (RecordStoreHighScores_jclinit(), RecordStoreHighScores_hashTable).get_(((JObject)(highScoreName)));
        if (highScoresCanBeNull == null) {
            HighScores highScores;
            highScores = (RecordStoreHighScores { }).jinit_RecordStoreHighScores_6(abeClientInformation, gameInfo, highScoreName, heading, columnTwoHeading, recordComparatorInterface);
            (RecordStoreHighScores_jclinit(), RecordStoreHighScores_hashTable).put(highScores.getName(), highScores);
            return highScores;
        }
        return ((HighScores)(highScoresCanBeNull));
}


