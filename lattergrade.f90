program lettergrade
    implicit none
    real score
    print *, "enter the score"
    read *, score
    if (score >= 93) then 
        write(*,*) "letter grade is a"
    else if(score >= 90 .and. score<93) then
        write(*,*) "letter grade is a-"
    else if(score >= 87 .and. score<90) then
        write(*,*) "letter grade is b+"
    else if(score<87)then
        write(*,*) "letter grade is b"

    end if 
    end

    
