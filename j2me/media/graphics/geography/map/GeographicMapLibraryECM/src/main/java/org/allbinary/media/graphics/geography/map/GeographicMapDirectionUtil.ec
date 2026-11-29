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
import "DirectionFactory"
import "Direction"
import "GeographicMapCellPosition"
import "StringMaker"
import "CellPosition"

public class GeographicMapDirectionUtil : JObject
{
public:
   JString MESSAGE;
   JString ERROR;
   JString EQUAL;

   void jfields_GeographicMapDirectionUtil()
   {
    this.MESSAGE = JR_lit("Cell Position should have been cached!!!");
    this.ERROR = JR_lit("Error: ");
    this.EQUAL = JR_lit(" == ");
   }
   GeographicMapDirectionUtil jinit_GeographicMapDirectionUtil_0()
   {
      jinit_JObject_0();
      jfields_GeographicMapDirectionUtil();
      {
      }
      return this;
   }
   virtual Direction getDirectionFromCellPositionToAdjacentCellPosition(GeographicMapCellPosition fromGeographicMapCellPosition, GeographicMapCellPosition toGeographicMapCellPosition)
   {
        int fromColumn;
        int fromRow;
        int goColumn;
        int goRow;
        DirectionFactory directionFactory;
        fromColumn = fromGeographicMapCellPosition.getColumn();
        fromRow = fromGeographicMapCellPosition.getRow();
        goColumn = toGeographicMapCellPosition.getColumn();
        goRow = toGeographicMapCellPosition.getRow();
        directionFactory = DirectionFactory_getInstance();
        if (fromColumn - 1 == goColumn) {
            return directionFactory.LEFT;
        } else if (fromColumn + 1 == goColumn) {
            return directionFactory.RIGHT;
        } else if (fromRow - 1 == goRow) {
            return directionFactory.UP;
        } else if (fromRow + 1 == goRow) {
            return directionFactory.DOWN;
        } else if (fromGeographicMapCellPosition == toGeographicMapCellPosition) {
            return directionFactory.NO_DIRECTION;
        } else if (fromRow == goRow && fromColumn == goColumn) {
            JR_throw((Exception { }).jinit_Exception_1(this.MESSAGE));
        }
        return directionFactory.NOT_BORDERED_WITH;
   }
   virtual Direction getEightDirectionFromCellPositionToAdjacentCellPosition(GeographicMapCellPosition fromGeographicMapCellPosition, GeographicMapCellPosition toGeographicMapCellPosition)
   {
        int fromColumn;
        int fromRow;
        int goColumn;
        int goRow;
        DirectionFactory directionFactory;
        fromColumn = fromGeographicMapCellPosition.getColumn();
        fromRow = fromGeographicMapCellPosition.getRow();
        goColumn = toGeographicMapCellPosition.getColumn();
        goRow = toGeographicMapCellPosition.getRow();
        directionFactory = DirectionFactory_getInstance();
        if (fromRow == goRow) {
            if (fromColumn - 1 == goColumn) {
                return directionFactory.LEFT;
            } else if (fromColumn + 1 == goColumn) {
                return directionFactory.RIGHT;
            }
        } else if (fromRow - 1 == goRow) {
            if (fromColumn == goColumn) {
                return directionFactory.UP;
            }
            if (fromColumn - 1 == goColumn) {
                return directionFactory.UP_LEFT;
            } else if (fromColumn + 1 == goColumn) {
                return directionFactory.UP_RIGHT;
            }
        } else if (fromRow + 1 == goRow) {
            if (fromColumn == goColumn) {
                return directionFactory.DOWN;
            }
            if (fromColumn - 1 == goColumn) {
                return directionFactory.DOWN_LEFT;
            } else if (fromColumn + 1 == goColumn) {
                return directionFactory.DOWN_RIGHT;
            }
        } else if (fromGeographicMapCellPosition == toGeographicMapCellPosition) {
            return directionFactory.NO_DIRECTION;
        } else if (fromRow == goRow && fromColumn == goColumn) {
            JR_throw((Exception { }).jinit_Exception_1(this.MESSAGE));
        }
        return directionFactory.NOT_BORDERED_WITH;
   }
   virtual Direction getDirectionFromCellPositionToCellPosition(GeographicMapCellPosition fromGeographicMapCellPosition, GeographicMapCellPosition toGeographicMapCellPosition)
   {
      StringMaker jtemp1;
      StringMaker jtemp2;
      StringMaker jtemp3;
      StringMaker jtemp4;
      StringMaker jtemp5;
        int fromColumn;
        int fromRow;
        int goColumn;
        int goRow;
        DirectionFactory directionFactory;
        StringMaker stringMaker;
        JString string;
        fromColumn = fromGeographicMapCellPosition.getColumn();
        fromRow = fromGeographicMapCellPosition.getRow();
        goColumn = toGeographicMapCellPosition.getColumn();
        goRow = toGeographicMapCellPosition.getRow();
        directionFactory = DirectionFactory_getInstance();
        if (fromColumn > goColumn) {
            return directionFactory.LEFT;
        } else if (fromColumn < goColumn) {
            return directionFactory.RIGHT;
        } else if (fromRow > goRow) {
            return directionFactory.UP;
        } else if (fromRow < goRow) {
            return directionFactory.DOWN;
        }
        stringMaker = (StringMaker { }).jinit_StringMaker_0();
        jtemp3 = stringMaker.append(CellPosition_toStringCellPosition(fromGeographicMapCellPosition));
        jtemp2 = jtemp3.append(JR_lit(" == "));
        jtemp1 = jtemp2.append(CellPosition_toStringCellPosition(toGeographicMapCellPosition));
        string = jtemp1.toString();
        stringMaker.delete_(0, stringMaker.length());
        jtemp5 = stringMaker.append(JR_lit("Error: "));
        jtemp4 = jtemp5.append(string);
        JR_throw((Exception { }).jinit_Exception_1(jtemp4.toString()));
   }
   virtual Direction getEightDirectionFromCellPositionToCellPosition(GeographicMapCellPosition fromGeographicMapCellPosition, GeographicMapCellPosition toGeographicMapCellPosition)
   {
        int fromColumn;
        int fromRow;
        int goColumn;
        int goRow;
        DirectionFactory directionFactory;
        StringMaker stringBuffer;
        fromColumn = fromGeographicMapCellPosition.getColumn();
        fromRow = fromGeographicMapCellPosition.getRow();
        goColumn = toGeographicMapCellPosition.getColumn();
        goRow = toGeographicMapCellPosition.getRow();
        directionFactory = DirectionFactory_getInstance();
        if (fromGeographicMapCellPosition == toGeographicMapCellPosition) {
            return directionFactory.NO_DIRECTION;
        } else if (fromRow == goRow) {
            if (fromColumn > goColumn) {
                return directionFactory.LEFT;
            } else if (fromColumn < goColumn) {
                return directionFactory.RIGHT;
            }
        } else if (fromRow > goRow) {
            if (fromColumn > goColumn) {
                return directionFactory.UP_LEFT;
            } else if (fromColumn < goColumn) {
                return directionFactory.UP_RIGHT;
            } else if (fromColumn == goColumn) {
                return directionFactory.UP;
            }
        } else if (fromRow < goRow) {
            if (fromColumn > goColumn) {
                return directionFactory.DOWN_LEFT;
            } else if (fromColumn < goColumn) {
                return directionFactory.DOWN_RIGHT;
            } else if (fromColumn == goColumn) {
                return directionFactory.DOWN;
            }
        }
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(this.ERROR);
        stringBuffer.append(CellPosition_toStringCellPosition(fromGeographicMapCellPosition));
        stringBuffer.append(this.EQUAL);
        stringBuffer.append(CellPosition_toStringCellPosition(toGeographicMapCellPosition));
        JR_throw((Exception { }).jinit_Exception_1(stringBuffer.toString()));
   }
};

GeographicMapDirectionUtil GeographicMapDirectionUtil_instance;

void GeographicMapDirectionUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   GeographicMapDirectionUtil_instance = (GeographicMapDirectionUtil { }).jinit_GeographicMapDirectionUtil_0();
}

GeographicMapDirectionUtil GeographicMapDirectionUtil_getInstance()
{
        return (GeographicMapDirectionUtil_jclinit(), GeographicMapDirectionUtil_instance);
}


