import React, { Component } from 'react';
import contact from './Images/contact.jpg';

class Contact extends Component {
    constructor(props) {
        super(props)

        this.state = {

        }
    }

    render() {
        return (
            <div style={{ backgroundImage: `url(${contact})`, height: '1000px', backgroundPosition: "center", backgroundRepeat: "no-repeat", backgroundSize: 'cover' }}>
                <div >
                    <h1 style={{ text: "white" }}>CONTACT </h1><br />
                    <br />

                    <center>
                        <table border='4' className="table table-bordered table-solid" >

                            <tr >
                                &nbsp;<th>Name </th>  &nbsp;
                                <th>Email ID</th>&nbsp;
                                <th>Contact Number</th>&nbsp;&nbsp;


                            </tr>
                            <tr>
                                &nbsp; <td>Tejas jawale</td>&nbsp;
                                <td>member1@example.com</td>&nbsp;
                                <td>9000000001</td>&nbsp;&nbsp;
                            </tr>



                            <tr>
                                &nbsp; <td>Ruchita Patil</td>&nbsp;
                                <td>member2@example.com</td>&nbsp;
                                <td>9000000002</td>&nbsp;&nbsp;
                            </tr>


                            <tr>
                                &nbsp; <td>Mayur Nigade</td>&nbsp;
                                <td>member3@example.com</td>&nbsp;
                                <td>9000000003</td>&nbsp;&nbsp;
                            </tr>


                            <tr>
                                &nbsp; <td>Pankaj Desai</td>&nbsp;
                                <td>member4@example.com</td>&nbsp;
                                <td>9000000004</td>&nbsp;&nbsp;
                            </tr>


                            <tr>
                                &nbsp; <td>AkshayKumar Girmal</td>&nbsp;
                                <td>member5@example.com</td>&nbsp;
                                <td>9000000005</td>&nbsp;&nbsp;
                            </tr>


                            <tr>
                                &nbsp; <td>Atharva Bondre</td>&nbsp;
                                <td>member6@example.com</td>&nbsp;
                                <td>9000000006</td>&nbsp;&nbsp;
                            </tr>


                        </table>
                    </center>
                </div>
            </div>


        )
    }
}

export default Contact;