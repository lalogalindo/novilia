import {useParams} from 'react-router-dom';import {InvitationEditor} from '../../components/editor/InvitationEditor';import {mockInvitations} from '../../data/mockData';
export function InvitationEditPage(){const {id}=useParams();const inv=mockInvitations.find(i=>i.id===id)??mockInvitations[0];return <InvitationEditor invitation={inv}/>}
