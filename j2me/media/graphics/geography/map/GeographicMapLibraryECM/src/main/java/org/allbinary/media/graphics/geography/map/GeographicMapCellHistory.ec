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
// package org.allbinary.media.graphics.geography.map
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "UpdateMyFontInterface"
import "LogUtil"
import "BooleanFactory"
import "BasicArrayList"
import "TextAnimation"
import "AnimationBehavior"
import "Animation"
import "UpdateMyFontProcessor"
import "MyFontProcessor"
import "BasicArrayListD"
import "Font"
import "Graphics"
import "GeographicMapCellPosition"
import "BasicDecimal"
import "AllBinaryTiledLayer"
import "GPoint"
import "BasicColorFactory"
import "CommonStrings"
import "BasicGeographicMap"

public class GeographicMapCellHistory : JObject
{
public:
   LogUtil logUtil;
   BooleanFactory booleanFactory;
   BasicArrayList list;
   BasicArrayList visitedList;
   JString MISSED_INFO;
   Animation animation;
   MyFontProcessor myFontProcessor;
   int totalVisited;
   int halfWidth;
   int fontHeight;
   int RED;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "UpdateMyFontInterface") || JObject::jimplements(jname);
   }

   void jfields_GeographicMapCellHistory()
   {
      BasicColorFactory jtemp2;
    this.logUtil = LogUtil_getInstance();
    this.booleanFactory = BooleanFactory_getInstance();
    this.MISSED_INFO = JR_lit("Missed");
    this.animation = (TextAnimation { }).jinit_TextAnimation_2(this.MISSED_INFO, AnimationBehavior_getInstance());
    this.myFontProcessor = (UpdateMyFontProcessor { }).jinit_UpdateMyFontProcessor_1(this);
    this.halfWidth = 0;
    this.fontHeight = 0;
    jtemp2 = BasicColorFactory_getInstance();
    this.RED = jtemp2.RED.intValue();
   }
   GeographicMapCellHistory jinit_GeographicMapCellHistory_0()
   {
      jinit_JObject_0();
      jfields_GeographicMapCellHistory();
      {
        this.list = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        this.visitedList = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        this.init();
      }
      return this;
   }
   virtual void updateMeasurement(Graphics graphics)
   {
        Font font;
        font = graphics.getFont_0();
        this.fontHeight = font.getHeight_0();
        this.myFontProcessor = MyFontProcessor_getInstance();
   }
   virtual int getTotalVisited()
   {
        return this.totalVisited;
   }
   virtual int getTotalNotVisited()
   {
        return this.getSize() - this.totalVisited;
   }
   virtual int getSize()
   {
        return this.list.size();
   }
   virtual void trackAll(BasicArrayList list)
   {
        int size;
        GeographicMapCellPosition geographicMapCellPosition;
        size = list.size();
        this.list.ensureCapacity(size);
        this.visitedList.ensureCapacity(size);
        geographicMapCellPosition = null;
        { int index; for (index = 0; index < size; index++) {
            geographicMapCellPosition = ((GeographicMapCellPosition)(list.get_(index)));
            this.track(geographicMapCellPosition);
        } }
   }
   virtual void track(GeographicMapCellPosition geographicMapCellPosition)
   {
        if (!this.list.contains(geographicMapCellPosition)) {
            this.list.add(geographicMapCellPosition);
            this.visitedList.add(this.booleanFactory.FALSE);
        }
   }
   virtual BasicArrayList getTracked()
   {
        return this.list;
   }
   virtual BasicArrayList getVisited()
   {
        return this.visitedList;
   }
   virtual GeographicMapCellPosition getAfterIfNotLast(GeographicMapCellPosition geographicMapCellPosition)
   {
        BasicArrayList localList;
        int index;
        localList = this.list;
        index = localList.indexOf(geographicMapCellPosition);
        if (localList.size() > index + 1) {
            return ((GeographicMapCellPosition)(localList.get_(index + 1)));
        }
        return geographicMapCellPosition;
   }
   virtual GeographicMapCellPosition getFirstUnvisited()
   {
        BasicArrayList localList;
        BasicArrayList localVisitedList;
        int size;
        Boolean value;
        localList = this.list;
        localVisitedList = this.visitedList;
        size = localVisitedList.size();
        value = null;
        { int index; for (index = 0; index < size; index++) {
            value = ((Boolean)(this.visitedList.get_(index)));
            if (value == this.booleanFactory.FALSE) {
                return ((GeographicMapCellPosition)(localList.get_(index)));
            }
        } }
        return ((GeographicMapCellPosition)(localList.get_(0)));
   }
   virtual int getFirstUnvisitedIndex()
   {
        BasicArrayList localVisitedList;
        int size;
        Boolean value;
        localVisitedList = this.visitedList;
        size = localVisitedList.size();
        value = null;
        { int index; for (index = 0; index < size; index++) {
            value = ((Boolean)(this.visitedList.get_(index)));
            if (value == this.booleanFactory.FALSE) {
                return index;
            }
        } }
        return 0;
   }
   virtual BasicArrayList getInPathButNotTracked(BasicArrayList pathList)
   {
        BasicArrayList inPathButNotTrackedList;
        BasicArrayList localList;
        int size;
        GeographicMapCellPosition geographicMapCellPosition;
        inPathButNotTrackedList = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        localList = this.list;
        size = pathList.size();
        geographicMapCellPosition = null;
        { int index; for (index = 0; index < size; index++) {
            geographicMapCellPosition = ((GeographicMapCellPosition)(pathList.get_(index)));
            if (!localList.contains(geographicMapCellPosition)) {
                inPathButNotTrackedList.add(geographicMapCellPosition);
            }
        } }
        return inPathButNotTrackedList;
   }
   virtual bool isVisited(GeographicMapCellPosition geographicMapCellPosition)
   {
        int index;
        index = this.list.indexOf(geographicMapCellPosition);
        if (index != -1) {
            Boolean value;
            value = ((Boolean)(this.visitedList.get_(index)));
            if (value == this.booleanFactory.TRUE) {
                return true;
            }
        } else {
        }
        return false;
   }
   virtual bool visit(GeographicMapCellPosition geographicMapCellPosition)
   {
        int index;
        Boolean value;
        index = this.list.indexOf(geographicMapCellPosition);
        value = null;
        if (index != -1) {
            Boolean TRUE;
            value = ((Boolean)(this.visitedList.get_(index)));
            TRUE = this.booleanFactory.TRUE;
            if (value != TRUE) {
                this.visitedList.set_(index, TRUE);
                this.totalVisited++;
                return true;
            }
        } else {
        }
        return false;
   }
   virtual bool isAllVisited()
   {
        if (this.totalVisited == this.getSize() - 1) {
            return true;
        } else {
            return false;
        }
   }
   virtual bool isAllVisited2()
   {
        if (this.totalVisited == this.getSize()) {
            return true;
        } else {
            return false;
        }
   }
   virtual bool isPortionVisited(BasicDecimal basicDecimal)
   {
        int size;
        int numberRequired;
        int numberNotVisited;
        size = this.getSize();
        numberRequired = (size << basicDecimal.getScaledFactor()) / ((int) basicDecimal.getUnscaled());
        numberNotVisited = this.getSize() - 1 - this.totalVisited;
        if (size - numberNotVisited > numberRequired) {
            return true;
        } else {
            return false;
        }
   }
   virtual void reset()
   {
        BasicArrayList localVisitedList;
        Boolean localFalseBoolean;
        int size;
        localVisitedList = this.visitedList;
        localFalseBoolean = this.booleanFactory.FALSE;
        size = localVisitedList.size();
        { int index; for (index = size - 1; index >= 0; index--) {
            localVisitedList.set_(index, localFalseBoolean);
        } }
        this.totalVisited = 0;
   }
   void paintNotVisitedRelativeToPoint(Graphics graphics, AllBinaryTiledLayer tiledLayer, GPoint point)
   {
      Font jtemp1;
        int x;
        int y;
        int height;
        x = point.getX() - tiledLayer.getXP();
        y = point.getY() - tiledLayer.getYP();
        if (this.halfWidth == 0) {
            jtemp1 = graphics.getFont_0();
            this.halfWidth = (jtemp1.stringWidth_1_String(this.MISSED_INFO) >> 1);
        }
        height = 2 * this.fontHeight;
        this.animation.paintXY(graphics, x + this.halfWidth, y + (height));
   }
   virtual void paintNotVisited(Graphics graphics, BasicGeographicMap geographicMapInterface)
   {
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            BasicArrayList localVisitedList;
            int size;
            GeographicMapCellPosition geographicMapCellPosition;
            Boolean isCellVisitedBoolean;
            this.myFontProcessor.process(graphics);
            graphics.setColor_1_int(this.RED);
            localVisitedList = this.visitedList;
            size = localVisitedList.size();
            geographicMapCellPosition = null;
            isCellVisitedBoolean = null;
            
            { int index; for (index = size; --index >= 0; ) {
                geographicMapCellPosition = ((GeographicMapCellPosition)(this.list.get_(index)));
                isCellVisitedBoolean = ((Boolean)(localVisitedList.get_(index)));
                if (!isCellVisitedBoolean.booleanValue()) {
                    this.paintNotVisitedRelativeToPoint(graphics, geographicMapInterface.getAllBinaryTiledLayer(), geographicMapCellPosition.getPoint());
                }
            } }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            CommonStrings commonStrings;
            commonStrings = CommonStrings_getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, JR_lit("paintNotVisited"), e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual void init()
   {
        this.list.clear();
        this.visitedList.clear();
        this.totalVisited = 0;
   }
};

GeographicMapCellHistory * GeographicMapCellHistory_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY;

void GeographicMapCellHistory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   GeographicMapCellHistory_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY = ((GeographicMapCellHistory *) JR_newArray(sizeof(GeographicMapCellHistory), 0));
}


